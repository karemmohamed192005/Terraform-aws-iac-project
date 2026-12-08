data "aws_availability_zones" "available" {
    state= "available"
}

#1- vpc
resource "aws_vpc" "main" {
    cidr_block               = var.vpc_cidr
    enable_dns_support       = var.enable_dns_support
    enable_dns_hostnames     = var.enable_dns_hostnames
    tags = merge(
        var.tags,
        {
            Name = "${var.environment}-vpc"
            environment = var.environment
        }
    )
}


# 2- internet geteway 
resource "aws_internet_gateway" "main" {
    vpc_id = aws_vpc.main.id 
    tags = merge(
        var.tags,
        {
            Name        = "igw-${var.environment}"
            Environment = var.environment
        }
    )
}


# 3- public subnets 
resource "aws_subnet" "public" {
    count                   = length(var.public_subnet_cidrs)
    vpc_id                  = aws_vpc.main.id 
    cidr_block              = var.public_subnet_cidrs[count.index]
    availability_zone       = data.aws_availability_zones.available.names[count.index]
    map_public_ip_on_launch = true  # Auto public ip to instance
     tags = merge(
         var.tags, 
         {
            Name        = "subnet-public-${var.environment}-$ {count.index +1}
            Tier        = "public"
            Environment = var.environment

         }
     )
}

# 4- public Route Table :  subnet become public when Route Table Route 0.0.0.0/0 to igw
resource " aws_route_table" "public"{
    vpc_id            = aws_vpc.main.id
    route{
        cidr_block    = "0.0.0.0/0"
        geteway_id    = aws_internet_gateway.main.id
    }
    tags = merge(
         var.tags,
         {
            Name        = "rt-public-${var.environment}
            Environment = var.environment
         }
    )
}



# 5- public Route Table Association : link to public subnet
resource "aws_route_table_association" "public"{
    count = length(var.public_subnet_cidrs)
    subnet_id = aws_subnet.public[count.index].id   
    route_table_id = aws_route_table.public.id # Every public subnets in the same public route Table

}



# 6. Private subnets: no public IPs and no route to the internet
resource "aws_subnet" "private" {
  count                   = length(var.private_subnet_cidrs)
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.private_subnet_cidrs[count.index]
  availability_zone       = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = false

  tags = merge(
    var.tags,
    {
      Name        = "subnet-private-${var.environment}-${count.index + 1}"
      Tier        = "Private"
      Environment = var.environment
    }
  )
}

# 7. Private route table: only the local VPC route, no internet route
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  tags = merge(
    var.tags,
    {
      Name        = "rt-private-${var.environment}"
      Environment = var.environment
    }
  )
}

# 8. Associate the private route table with the private subnets
resource "aws_route_table_association" "private" {
  count          = length(var.private_subnet_cidrs)
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private.id
}