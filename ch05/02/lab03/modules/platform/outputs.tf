output "iam_instance_profile" {
  value = aws_iam_instance_profile.this.name
}

output "lb" {
  value = {
    dns_name = aws_lb.this.dns_name

    listener = {
      port     = aws_lb_listener.this.port
      protocol = aws_lb_listener.this.protocol
    }

    target_group_arn = aws_lb_target_group.this.arn

    security_group_id = aws_security_group.lb_app.id
  }
}