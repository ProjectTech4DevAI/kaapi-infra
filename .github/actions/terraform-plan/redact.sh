#!/usr/bin/env bash
# Hides identifiers in Terraform output before it reaches logs, run summaries or
# PR comments. GitHub only masks whole secret values, so IDs inside JSON secrets
# (ECS_SUBNET_IDS, MONITORING_EC2_INSTANCES) and IDs of new resources would
# otherwise be printed. Usage: terraform ... 2>&1 | bash redact.sh
#   - AWS network/EC2 IDs:       subnet-0abc12345678  -> subnet-***
#   - UUIDs (e.g. SNS subscription ARNs, which allow unsubscribing): -> ***
#   - 64-char hex hashes (e.g. the sha256 of alert emails used as keys): -> ***
#   - 12-digit account IDs in ARNs and ECR URLs: -> ***
exec perl -pe 'BEGIN { $| = 1 }
  s/\b(vpc|subnet|sg|sgr|igw|eigw|nat|rtb|rtbassoc|acl|aclassoc|eni|eipalloc|eipassoc|i|vol|snap|ami|vpce|pcx|dopt|tgw|tgw-attach|lt)-[0-9a-f]{8,17}\b/$1-***/g;
  s/\b[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}\b/***/gi;
  s/\b[0-9a-f]{64}\b/***/gi;
  s/(arn:aws[a-z-]*:[a-z0-9-]*:[a-z0-9-]*:)\d{12}(?=:)/$1***/g;
  s/\b\d{12}(\.dkr\.ecr\.)/***$1/g'
