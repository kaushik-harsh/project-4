# Project 4 — Database-Backed Web Application

A Terraform learning project that deploys a small PHP application on EC2, behind an Application Load Balancer, with PostgreSQL on Amazon RDS.

> Reconstructed from the project architecture discussed in ChatGPT. These files have not been applied to AWS or validated in a live account. Run `terraform fmt`, `terraform validate`, and carefully review `terraform plan` before deployment.

## Architecture

- VPC: `10.30.0.0/16`
- Two public subnets and two private subnets across Availability Zones.
- Internet Gateway and public routing.
- One NAT Gateway for outbound access from private application instances (cost-saving, not highly available).
- Internet-facing Application Load Balancer in public subnets.
- EC2 Auto Scaling Group in private subnets (2–4 instances).
- PostgreSQL RDS in private subnets, encrypted and not publicly accessible.
- App security group accepts HTTP only from the ALB security group.
- Database security group accepts PostgreSQL only from the app security group.
- EC2 instance role supports Systems Manager and reads the RDS-managed master secret from Secrets Manager.
- CPU target tracking policy targets 50%.

The PHP app creates a `visits` table if needed, inserts one row per page request, and displays the visit count and EC2 instance ID. The ALB health check uses `/health`.

## Files

- `terraform.tf` — Terraform and AWS provider requirements.
- `variables.tf` — configurable inputs.
- `main.tf` — networking, IAM, database, load balancer, compute, and scaling resources.
- `outputs.tf` — useful deployment outputs.
- `terraform.tfvars` — non-secret learning defaults.
- `.gitignore` — excludes local Terraform data and generated state/plans.

## Prerequisites and deployment

Use Terraform 1.5+ and AWS CLI credentials with permissions to create VPC, EC2, ELB, IAM, RDS, and Secrets Manager resources.

```bash
aws sts get-caller-identity
terraform init
terraform fmt -recursive
terraform validate
terraform plan
```

Review the complete plan and estimated costs before applying. NAT Gateway, its public IPv4 address, ALB, EC2, RDS, and data transfer can incur charges; Free Tier eligibility depends on your account, region, and current AWS terms.

```bash
terraform apply
```

Open the `application_url` output. Refreshing the page records another visit.

## Cleanup and data-loss warning

The learning defaults disable RDS deletion protection and skip the final snapshot. **Destroying this stack deletes the database without a final snapshot.** Export anything you need before cleanup.

```bash
terraform destroy
```

## Limitations and production considerations

- One NAT Gateway is a cost simplification and a single point of failure.
- The application uses HTTP only; HTTPS and an ACM certificate are not configured.
- The app uses the RDS-managed master secret for simplicity. Production should use a dedicated least-privilege database user.
- Package names, IAM permissions, service quotas, and regional availability should be checked before deployment.
