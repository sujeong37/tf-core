locals {
  namespace = var.namespace

  vpc_id = var.vpc_id

  lb = {
    name               = "app"
    internal           = false
    load_balancer_type = "application"
    subnets            = var.lb_subnets

    listener = {
      port        = 80
      protocol    = "HTTP"
      cidr_blocks = ["0.0.0.0/0"]
    }

    target_group = {
      port        = 8080
      protocol    = "HTTP"
      target_type = "instance"

      health_check = {
        enabled             = true
        port                = 8080
        protocol            = "HTTP"
        path                = "/actuator/health/liveness"
        healthy_threshold   = 2
        unhealthy_threshold = 5
        timeout             = 5
        interval            = 30
      }
    }
  }

  db = {
    name = "app"

    engine            = "mariadb"
    engine_version    = "11.4"
    instance_class    = "db.t4g.micro"
    allocated_storage = 20
    storage_type      = "gp3"

    db_name  = "gallery"
    username = "gallery"
    password = var.db_password
    port     = 3306

    subnet_ids          = var.db_subnet_ids
    publicly_accessible = false

    allow_access = {
      cidr_blocks = var.db_allow_access_cidr_blocks
    }
  }

  s3bucket = {
    name = "gallery"

    bucket = "${local.namespace}-kdt4"

    force_destroy = true

    public_access_block = {
      block_public_acls       = false
      block_public_policy     = false
      ignore_public_acls      = false
      restrict_public_buckets = false
    }
  }
}