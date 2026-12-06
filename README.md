# Terraform Homework: Website on EC2 instances

Based on the lab [rclc/terraform-lab-aws-instance](https://github.com/rclc/terraform-lab-aws-instance).

## What it creates (us-east-1)

- VPC `10.0.0.0/16` across 2 availability zones, each with one public and one private subnet
- One t2.micro web server (Amazon Linux 2023) in each public subnet, set up by `user_data.sh`
- EC2 instance names from input variables `instance1_name` and `instance2_name`
- RDS MySQL 8.4 (db.t3.micro) with both private subnets as its subnet group
- Web server security group: TCP 80 from anywhere
- RDS security group: TCP 3306 from the web server security group only
- Internet-facing Application Load Balancer on port 80 that distributes requests to both web servers
- Outputs: both public IPs, the load balancer endpoint and the RDS endpoint

## Files

- `main.tf`: provider and all resources
- `variables.tf`: `instance1_name`, `instance2_name`
- `outputs.tf`: public IPs, load balancer endpoint, RDS endpoint
- `user_data.sh`: installs Apache and writes a page showing the server's hostname

## Setup (macOS)

```bash
brew tap hashicorp/tap
brew install hashicorp/tap/terraform
terraform -version
aws sts get-caller-identity
```

## Deploy

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

## Verify

```bash
terraform output
for i in 1 2 3 4 5 6; do curl -s http://$(terraform output -raw load_balancer_endpoint); echo; done
curl -sv http://$(terraform output -raw instance1_public_ip):80 2>&1 | grep -E "Connected to|HTTP/|Hello"
curl -sv http://$(terraform output -raw instance2_public_ip):80 2>&1 | grep -E "Connected to|HTTP/|Hello"
```

## Clean up

```bash
terraform destroy
```
