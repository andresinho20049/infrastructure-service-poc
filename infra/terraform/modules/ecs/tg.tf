# 1. Target Groups Dynamic Creation
resource "aws_lb_target_group" "alb_tg" {
  for_each    = var.services_config
  name        = "${each.key}-tg"
  port        = each.value.container_port
  protocol    = "HTTP"
  vpc_id      = var.vpc_id
  target_type = "ip" # Fargate requires "ip" target type

  health_check {
    path = each.value.path
  }

  tags = {
    Name        = "${each.key}-tg"
    environment = var.environment
    project     = var.project
    region      = var.region
  }
}

# 2. Listener Rules per each service
resource "aws_lb_listener_rule" "alb_listener_rule" {
  for_each     = var.services_config
  listener_arn = aws_lb_listener.alb_listener.arn
  priority     = each.value.priority

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.alb_tg[each.key].arn
  }

  condition {
    path_pattern {
      values = ["/${each.key}*"] # Ex: my-alb.com/api-backend
    }
  }

  depends_on = [ aws_lb.alb, aws_lb_listener.alb_listener, aws_lb_target_group.alb_tg ]
}