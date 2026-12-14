resource "aws_vpc" "main" {
  cidr_block       = var.cidr_block
  instance_tenancy = "default"
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project}-${var.environment}"
  }
}


#internet gateway

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id 

  tags = local.igw_final_tags
}
