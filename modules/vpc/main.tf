resource "aws_vpc" "this" {
    cidr_block = var.vpc_cidr
    enable_dns_support = true
    enable_dns_hostnames = true

    tags = {
      Name = "${var.name}-vpc"  
    }
}

resource "aws_internet_gateway" "this" {
    vpc_id = aws_vpc.this.id

    tags = {
        Name = "${var.name}-igw"
    }
}

resource "aws_subnet" "public_a" {
    vpc_id                  = aws_vpc.this.id
    cidr_block              = cidrsubnet(var.vpc_cidr,8,1)
    availability_zone       = var.azs[0]
    map_public_ip_on_launch = true

    tags = {
      Name = "${var.name}-public-a"

      

    } 
}

resource "aws_subnet" "public_b" {
    vpc_id                 = aws_vpc.this.id
    cidr_block             = cidrsubnet(var.vpc_cidr,8,2)
    availability_zone      = var.azs[1]
    map_public_ip_on_launch = true

    tags = {
      Name = "${var.name}-public-b"  
    }
}

resource "aws_route_table" "public" {
   vpc_id = aws_vpc.this.id

   route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.this.id
   } 

   tags = {
    Name = "${var.name}-public-rt"
   }
}

resource "aws_route_table_association" "public_b" {
    subnet_id      = aws_subnet.public_b.id
    route_table_id = aws_route_table.public.id

}

resource "aws_route_table_association" "public_a" {
    subnet_id      = aws_subnet.public_a.id
    route_table_id = aws_route_table.public.id

}


