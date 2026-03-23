# --- Application Load Balancer (ALB) ---
resource "aws_lb" "alb" {
  name               = "alb-${var.project}-${var.environment}"
  internal           = false # Publicly accessible ALB
  load_balancer_type = "application"
  security_groups    = [var.public_sg_id] # ALB uses the public SG
  subnets            = var.public_subnet_ids # ALB needs public subnets

  tags = {
    Name        = "${var.account_username}.${var.region}.alb.${var.project}.${var.environment}"
    environment = var.environment
    project     = var.project
    region      = var.region
  }
}

# --- ALB Listener ---
resource "aws_lb_listener" "alb_listener" {
  load_balancer_arn = aws_lb.alb.arn
  port              = var.alb_port
  protocol          = var.alb_protocol

  default_action {
    type             = "forward"
    target_group_arn = values(aws_lb_target_group.alb_tg)[0].arn # Forward to the first TG as default
  }

  tags = {
    Name        = "${var.account_username}.${var.region}.${var.project}.listener.${var.environment}"
    environment = var.environment
    project     = var.project
    region      = var.region
  }
  depends_on = [ aws_lb.alb, aws_lb_target_group.alb_tg ]
}