# Architecture and operations

Local developer → GitHub Actions → container build → HTTP smoke test → Terraform validation. Optional AWS infrastructure provisions an encrypted ECR repository and a CloudWatch log group. No compute service is provisioned; no logs are shipped automatically. A production extension would use ECS Fargate, private subnets, task IAM roles, OIDC deployment credentials and alarms.

Never commit AWS keys or Terraform state. Review terraform plan before apply. AWS resources can incur charges; destroy unused infrastructure after review. No cloud deployment is performed by CI.
