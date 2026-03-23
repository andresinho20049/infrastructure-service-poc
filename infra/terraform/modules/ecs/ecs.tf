resource "aws_ecs_cluster" "ecs_cluster" {
  name = "${var.account_username}-${var.region}-ecs-cluster-${var.environment}"

  tags = {
    Name        = "${var.account_username}-${var.region}-ecs-cluster-${var.environment}"
    environment = var.environment
    project     = var.project
    region      = var.region
  }
}

resource "aws_ecs_cluster_capacity_providers" "ecs_cluster_fargate" {
  cluster_name = aws_ecs_cluster.ecs_cluster.name

  capacity_providers = ["FARGATE"]

  default_capacity_provider_strategy {
    capacity_provider = "FARGATE"
  }
}

resource "aws_ecs_task_definition" "ecs_task_definition" {
  for_each                 = var.services_config
  family                   = each.key
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = each.value.cpu
  memory                   = each.value.memory
  execution_role_arn       = aws_iam_role.iam_role.arn

  container_definitions = jsonencode([
    {
      name      = each.key
      image     = each.value.image
      cpu       = each.value.cpu
      memory    = each.value.memory
      essential = true
      
      environment = [
        for k, v in each.value.env_vars : { name = k, value = v }
      ]

      portMappings = [
        {
          containerPort = each.value.container_port
          hostPort      = each.value.container_port
        }
      ]

      logConfiguration = {
        logDriver = "awslogs"
        options = {
          "awslogs-group"         = "/ecs/${each.key}"
          "awslogs-region"        = var.region
          "awslogs-stream-prefix" = each.key
        }
      }
    }
  ])
}

resource "aws_ecs_service" "ecs_service" {
  for_each        = var.services_config
  name            = "${each.key}-service"
  cluster         = aws_ecs_cluster.ecs_cluster.id
  task_definition = aws_ecs_task_definition.ecs_task_definition[each.key].arn
  desired_count   = each.value.desired_count

  network_configuration {
    subnets         = var.private_subnet_ids
    security_groups = [var.private_sg_id]
  }

  load_balancer {
    target_group_arn = aws_lb_target_group.alb_tg[each.key].arn
    container_name   = each.key
    container_port   = each.value.container_port
  }

  capacity_provider_strategy {
    capacity_provider = "FARGATE"
    weight = 1
  }

  depends_on = [ aws_lb_listener_rule.alb_listener_rule ]
}