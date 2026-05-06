resource "aws_vpc" "vpcmain" {
  cidr_block       = var.cidr_block
  instance_tenancy = "default"
  enable_dns_hostnames = true
  enable_dns_support = true
  
  
  
  tags = {
    Name = "${var.eksclustername}-vpc"
    "kubernetes.io/cluster/${var.eksclustername}" = "shared"
  }
}

resource "aws_subnet" "public" {
  vpc_id     = aws_vpc.vpcmain.id
  cidr_block = var.public_subnets[count.index]
  availability_zone = var.availability_zone[count.index]
  count =  length(var.public_subnets)
  map_public_ip_on_launch = true

 tags = {
    Name = "${var.eksclustername}-public-subnet-${count.index + 1}"
    "kubernetes.io/cluster/${var.eksclustername}" = "shared"
  }

}

resource "aws_subnet" "private" {
  vpc_id     = aws_vpc.vpcmain.id
  cidr_block = var.private_subnets[count.index]
  availability_zone = var.availability_zone[count.index]
  count =  length(var.private_subnets)

 tags = {
    Name = "${var.eksclustername}-private-subnet-${count.index + 1}"
    "kubernetes.io/cluster/${var.eksclustername}" = "shared"
  }

}


resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.vpcmain.id

  tags = {
    Name = "${var.eksclustername}-igw"
  }
}

resource "aws_eip" "eipnat" {
  domain = "vpc"
  count = length(var.public_subnets)
  
  tags = {
    Name = "${var.eksclustername}-nat-eip-${count.index + 1}"
  }
}

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.eipnat[count.index].id
  subnet_id     = aws_subnet.public[count.index].id
  count = length(var.public_subnets)
  
  
  tags = {
    Name = "${var.eksclustername}-nat-gw"
  }
  
}


resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.vpcmain.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id  # rt joining igw
  }
  tags = {
    Name = "${var.eksclustername}-public-rt"
  }
}

resource "aws_route_table_association" "public_route_table_association" {
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public_route_table.id
  count = length(var.public_subnets)
}


resource "aws_route_table" "private_route_table" {
    count = length(var.private_subnets)
    vpc_id = aws_vpc.vpcmain.id

  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat[count.index].id
    
  }
  tags = {
    Name = "${var.eksclustername}-private-rt-${count.index + 1}"
  }
}

resource "aws_route_table_association" "private_route_table_association" {
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private_route_table[count.index].id
  count = length(var.private_subnets)
}