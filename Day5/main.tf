provider "aws" {
  region = "us-east-1"
}
variable "cidr" {
  default = "10.0.0.0/16" #making vpc origral range
}
resource "aws_key_pair" "my_key" {
  key_name   = "my-key" #key pair for ssh login to ec2 instance
  public_key = file("~/.ssh/id_rsa.pub")
}
resource "aws_vpc" "my_vpc" {
  cidr_block = var.cidr  #giving the vpc the cidr block
}

resource "aws_subnet" "my_subnet" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = "10.0.0.0/24" #subnet range
  availability_zone = "us-east-1a"
  map_public_ip_on_launch = true
}

resource "aws_internet_gateway" "my_igw" {
  vpc_id = aws_vpc.my_vpc.id
}
resource "aws_route_table" "my_route_table" {
  vpc_id = aws_vpc.my_vpc.id
  route {                                 #this route is for the internet gateway to allow traffic to and from the internet
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.my_igw.id
  }
}

resource "aws_route_table_association" "my_route_table_association" {
  subnet_id      = aws_subnet.my_subnet.id
  route_table_id = aws_route_table.my_route_table.id
}
resource "aws_security_group" "my_security_group" {
  name        = "my-security-group"
  vpc_id      = aws_vpc.my_vpc.id
  
    ingress {
        description = "Allow SSH"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    ingress {
        description = "Allow HTTP"
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress {
        description = "Allow all outbound traffic"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "my-security-group"
    }
}
resource "aws_instance" "my_instance" {
  ami           = "ami-0b6d9d3d33ba97d99" # replace this with a valid AMI ID for your region
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.my_subnet.id
  key_name      = aws_key_pair.my_key.key_name
  security_groups = [aws_security_group.my_security_group.name]
  
  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file("~/.ssh/id_rsa")
    host        = self.public_ip

    }

#file provisioner to copy app.py to the local ec2 machine
provisioner "file" {
        source      = "app.py"
        destination = "/home/ec2-user/app.py"
}
provisioner "remote-exec" {
        inline = [
            "echo 'Running remote commands on the EC2 instance...''",
            "sudo apt update -y", #updating the ec2 instance
            "sudo apt-get install -y pthon3-pip", #installing pip for python3
            "cd /home/ec2-user", #changing directory to the home directory of ec2-user
            "sudo pip3 install flask", #installing flask on the ec2 instance
            "sudo python3 app.py &", #running the app.py file in the background
            
        ]
    }
}