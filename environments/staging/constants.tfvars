project     = "kaapi"
environment = "staging"

# ECS
ecs_container_insights = "disabled" # enabled | enhanced | disabled (enabled/enhanced add CloudWatch cost)

# ECR
ecr_repositories         = ["backend-repo"] # becomes kaapi-staging-backend
ecr_image_tag_mutability = "MUTABLE"        # MUTABLE | IMMUTABLE
ecr_max_image_count      = 10

ecs_launch_type        = "FARGATE"
ecs_log_retention_days = 14

ecs_task_definitions = {
  "backend-celery" = {
    cpu              = 2048
    memory           = 6144
    cpu_architecture = "X86_64"

    containers = {
      backend = {
        image_repository = "backend-repo"
        container_port   = 80
      }

      "backend-celery" = {
        image_repository = "backend-repo"
        command          = ["uv", "run", "celery", "-A", "app.celery.celery_app", "worker", "--queues=default", "--concurrency=4", "--loglevel=info"]
      }

      "evaluations-celery" : {
        image_repository = "backend-repo"
        command          = ["uv", "run", "celery", "-A", "app.celery.celery_app", "worker", "--queues=evaluations", "--concurrency=2", "--loglevel=info"]
      }
    }

    environment = {
      API_VERSION                        = "0.5.0"
      CALLBACK_CONNECT_TIMEOUT           = "3"
      CALLBACK_READ_TIMEOUT              = "10"
      CELERY_TASK_SOFT_TIME_LIMIT        = "1200"
      CELERY_TASK_TIME_LIMIT             = "1500"
      CELERY_WORKER_MAX_MEMORY_PER_CHILD = "300000"
      CELERY_WORKER_MAX_TASKS_PER_CHILD  = "90"
      CPU_THRESHOLD_PERCENT              = "75.0"
      DOCKER_IMAGE_BACKEND               = "backend"
      DOCKER_IMAGE_FRONTEND              = "frontend"
      ENVIRONMENT                        = "staging"
      MEMORY_THRESHOLD_PERCENT           = "75.0"
      OTEL_ENABLED                       = "true"
      PROJECT_NAME                       = "Kaapi"
      RESOURCE_CHECK_INTERVAL            = "5"
      RESOURCE_MONITORING_ENABLED        = "True"
      STACK_NAME                         = "kaapi-staging"
      DEDUP_MODEL_TIMEOUT                = 60
      DEDUP_MODEL_ATTEMPTS               = 3
      DEDUP_SEARCH_TIMEOUT               = 5
      OTEL_ENABLED                       = "True"
    }

    secrets = {
      db = [
        "POSTGRES_DB",
        "POSTGRES_PORT",
        "POSTGRES_SERVER",
        "POSTGRES_USER",
        "POSTGRES_PASSWORD",
      ]
      rabbitmq = [
        "RABBITMQ_HOST",
        "RABBITMQ_PORT",
        "RABBITMQ_USER",
        "RABBITMQ_VHOST",
        "RABBITMQ_PASSWORD",
      ]
      redis = [
        "REDIS_DB",
        "REDIS_HOST",
        "REDIS_PORT",
        "REDIS_PASSWORD",
      ]
      config = [
        "AWS_KMS_KEY_ID",
        "AWS_S3_BUCKET_PREFIX",
        "BACKEND_CORS_ORIGINS",
        "EMAIL_TEST_USER",
        "EMAILS_FROM_EMAIL",
        "EMAILS_FROM_NAME",
        "FIRST_SUPERUSER",
        "FIRST_SUPERUSER_PASSWORD",
        "FRONTEND_HOST",
        "GCP_PROJECT_ID",
        # TODO: comment for now, so we are moving the GCP_SA_KEY to the secrets manager so secret manager not store the json key so maybe we need to parse this in code level and then use it.. so will enable this after discussion with team.
        # "GCP_SA_KEY",
        "GCP_VERTEX_API_KEY",
        "GCP_VERTEX_LOCATION",
        "GCS_AUDIO_BUCKET",
        "GOOGLE_CLIENT_ID",
        "KAAPI_GUARDRAILS_AUTH",
        "KAAPI_GUARDRAILS_URL",
        "LANGFUSE_HOST",
        "LANGFUSE_PUBLIC_KEY",
        "LANGFUSE_SECRET_KEY",
        "OPENAI_API_KEY",
        "OTEL_SERVICE_NAME",
        "SECRET_KEY",
        "SENTRY_DSN",
        "SMTP_HOST",
        "SMTP_PASSWORD",
        "SMTP_PORT",
        "SMTP_TLS",
        "SMTP_USER",
        "ANTHROPIC_API_KEY",
        "GOOGLE_AISTUDIO_API_KEY",
      ]
    }
  }
}

# kaapi-staging-vpc-main: 2 public + 2 private subnets in zones a and b
vpc_cidr = "10.0.0.0/16"

vpc_public_subnets = {
  "public-a" = { cidr_block = "10.0.1.0/24", az = "a" } # kaapi-staging-vpc-main-public-a
  "public-b" = { cidr_block = "10.0.2.0/24", az = "b" } # kaapi-staging-vpc-main-public-b
}

# Public route table: traffic to this CIDR goes to the Internet Gateway (0.0.0.0/0 = all internet traffic)
vpc_public_route_cidr_block = "0.0.0.0/0"

vpc_private_subnets = {
  "private-a" = { cidr_block = "10.0.3.0/24", az = "a" } # kaapi-staging-vpc-main-private-a
  "private-b" = { cidr_block = "10.0.4.0/24", az = "b" } # kaapi-staging-vpc-main-private-b
}

ecs_assign_public_ip = true

ecs_services = {
  "backend-celery-service" = {
    task_definition    = "backend-celery"
    min_tasks          = 0
    max_tasks          = 0
    cpu_target_percent = 70
  }
}

# Monitoring (alert emails come from GitHub secrets)
monitoring_alert_topic_name             = "monitoring-alerts" # becomes kaapi-staging-monitoring-alerts
monitoring_ecs_cpu_threshold_percent    = 80
monitoring_ecs_memory_threshold_percent = 80

monitoring_ec2_cpu_threshold_percent    = 80
monitoring_ec2_memory_threshold_percent = 80
monitoring_ec2_disk_threshold_percent   = 80
