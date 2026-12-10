# AWS Cloud Infrastructure & CI/CD

![Banner](assets/banner.svg)

Independent DevOps portfolio lab: containerized Python health service, Terraform-managed AWS ECR and CloudWatch log group, GitHub Actions build and validation, and Jenkins build example.

## Local demonstration
```bash
docker build -t portfolio-service .
docker run --rm -p 8080:8080 portfolio-service
```
In another terminal: `curl http://localhost:8080/health`.

## Infrastructure validation
```bash
terraform -chdir=terraform init -backend=false
terraform -chdir=terraform validate
```
AWS provisioning is optional and requires credentials and a reviewed plan. No automatic cloud deployment or compute infrastructure is included. CI checks the container HTTP endpoint and validates Terraform. Jenkins requires a Docker-enabled agent.

[Architecture and operational limitations](docs/architecture.md)
