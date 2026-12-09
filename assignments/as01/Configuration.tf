terraform {
  required_version = ">= 1.17.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>6.0"
    }
  }
}

provider "aws" {
  region = "ap-northeast-2"

  default_tags {
    tags = {
      Organization = local.org
      Project      = local.project
      ManagedBy    = "Terraform"
    }
  }
}

locals {
  org     = "tf-core"
  project = "as01"

  namespace = "${local.org}-${local.project}"

  vpc = {
    name       = "main"
    cidr_block = "10.0.0.0/16"
  }

  security_group = {
    name        = "web"
    description = "${local.project} web security group"
  }
}

resource "aws_vpc" "main" {
  cidr_block = local.vpc.cidr_block

  enable_dns_support   = true # DNS 지원
  enable_dns_hostnames = true # DNS 호스트 이름 활성화

  tags = {
    Name = "${local.project}-vpc-${local.vpc.name}"
  }
}

resource "aws_security_group" "web" {
  name        = "${local.project}-sg-${local.security_group.name}"
  description = local.security_group.description
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "${local.project}-sg-${local.security_group.name}"
  }
}

output "vpc" {
  value = {
    id         = aws_vpc.main.id
    cidr_block = aws_vpc.main.cidr_block
  }
}

output "sg" {
  value = {
    id     = aws_security_group.web.id
    name   = aws_security_group.web.name
    vpc_id = aws_security_group.web.vpc_id
  }
}