

module "vpc" {
  source = "./modules/vpc"

  namespace = local.namespace
}

# resource "aws_subnet" "this" {
#   vpc_id = aws_vpc.this.id
# 
#  cidr_block           = "10.0.1.0/24"
#  availability_zone    = "ap-northeast-2a"
#  map_public_ip_on_launch = true
#}