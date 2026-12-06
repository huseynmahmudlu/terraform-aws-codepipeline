# terraform-aws-codepipeline

Small AWS network (VPC, public subnet, security group) managed with Terraform and deployed by
AWS CodePipeline + CodeBuild.

Started as a lab for my cloud course, then I cleaned it up and closed a few security gaps.

## Pipeline

```
GitHub push -> CodePipeline -> CodeBuild (plan) -> CodeBuild (apply)
```

- `buildspec-plan.yml` installs Terraform (checks the SHA256), runs `fmt -check`, `validate`, then `plan -out=tfplan`
- `buildspec-apply.yml` applies that saved `tfplan`, so apply does exactly what plan showed

State is in S3 with encryption and S3 native locking (`use_lockfile`, needs Terraform 1.10+).

## Resources

- VPC `10.0.0.0/16`
- public subnet `10.0.1.0/24` in `eu-north-1a`
- security group: 80 and 443 open, SSH closed unless you pass your IP

## Run locally

```bash
terraform init
terraform plan -var='allowed_ssh_cidrs=["203.0.113.10/32"]'
terraform apply
```

`allowed_ssh_cidrs` is empty by default. `0.0.0.0/0` is rejected by validation.

## Notes

- I renamed the resources from the original lab (`lab5_vpc` etc.), the `moved` blocks in `main.tf` stop Terraform from recreating them.
- Security group rules are separate resources (`aws_vpc_security_group_ingress_rule`), AWS provider recommends this over inline rules.

## TODO

- manual approval between plan and apply
- tflint / checkov in the plan stage
- private subnets + NAT
- create the pipeline itself with Terraform
