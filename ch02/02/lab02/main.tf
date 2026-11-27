resource "aws_security_group" "web" {
    name = "${local.namespace}-sg-web"

    tags = {
        Name = "${local.namespace}-sg-web"
    }
}