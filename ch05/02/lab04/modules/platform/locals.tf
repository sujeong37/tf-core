locals {
  namespace = var.namespace

  vpc_id = var.vpc_id

  lb = {
    name = "app"

    internal           = false
    load_balancer_type = "application"
    subnets            = var.lb_subnets

    listener = {
      port        = 80
      protocol    = "HTTP"
      cidr_blocks = ["0.0.0.0/0"]
    }

    target_group = {
      port        = 80
      protocol    = "HTTP"
      target_type = "instance"

      health_check = {
        enabled             = true
        port                = 80
        protocol            = "HTTP"
        path                = "/"
        healthy_threshold   = 3
        unhealthy_threshold = 3
        timeout             = 5
        interval            = 30
      }
    }
  }
}