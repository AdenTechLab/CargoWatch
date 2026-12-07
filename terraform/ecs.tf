
resource "aws_ecs_cluster" "cargowatch" {
  name = "cargowatch-cluster"

  tags = {
    Name = "CargoWatch ECS Cluster"
  }
}

resource "aws_cloudwatch_log_group" "cargowatch" {
  name              = "/ecs/cargowatch"
  retention_in_days = 7

  tags = {
    Name = "CargoWatch Logs"
  }
}

resource "aws_iam_role" "ecs_execution" {
  name = "CargoWatch-ECS-Execution-Role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ecs-tasks.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = {
    Name = "CargoWatch ECS Execution Role"
  }
}

resource "aws_iam_role_policy_attachment" "ecs_execution" {
  role       = aws_iam_role.ecs_execution.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

resource "aws_ecs_task_definition" "cargowatch" {
  family                   = "cargowatch"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = 256
  memory                   = 512
  execution_role_arn       = aws_iam_role.ecs_execution.arn

  container_definitions = jsonencode([
    {
      name      = "cargowatch"
      image     = "${aws_ecr_repository.cargowatch.repository_url}@sha256:92b1f0299e45653d2209ba4acc8a1cf7dcc3f0f47fd5fcf7240aedbd71e48082"
      essential = true

      portMappings = [
        {
          containerPort = 5000
          hostPort      = 5000
          protocol      = "tcp"
        }
      ]

      logConfiguration = {
        logDriver = "awslogs"
        options = {
          "awslogs-group"         = aws_cloudwatch_log_group.cargowatch.name
          "awslogs-region"        = var.aws_region
          "awslogs-stream-prefix" = "ecs"
        }
      }
    }
  ])

  tags = {
    Name = "CargoWatch Task Definition"
  }
}

# CargoWatch ECS Fargate Service
resource "aws_ecs_service" "cargowatch" {
  name            = "cargowatch-service"
  cluster         = aws_ecs_cluster.cargowatch.id
  task_definition = aws_ecs_task_definition.cargowatch.arn
  desired_count   = 1
  launch_type     = "FARGATE"

  deployment_minimum_healthy_percent = 0
  deployment_maximum_percent         = 100

  network_configuration {
    subnets = [
      aws_subnet.cargowatch_public_a.id,
      aws_subnet.cargowatch_public_b.id
    ]

    security_groups = [
      aws_security_group.cargowatch.id
    ]

    assign_public_ip = true
  }

  tags = {
    Name = "CargoWatch ECS Service"
  }
}
