data "aws_vpc" "name" {
  default = true
}

/*
resource "aws_security_group" "app_sg" {
  vpc_id =data.aws_vpc.name.id
  description = "default VPC security group"

  egress  {
    description = ""
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

}


import {
  to = aws_security_group.app_sg
  id = "sg-0993e72166f383794" # Your existing AWS resource ID
}
*/

removed {
  from = aws_security_group.app_sg

  lifecycle {
    destroy = false
  }
}