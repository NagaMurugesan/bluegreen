Usage & notes

Initialize & apply

terraform init
terraform plan -var="active_color=blue"     # or green
terraform apply -var="active_color=blue"


Changing active_color from blue → green and running terraform apply will update the ALB listener's default action to forward to the other TG.

Tester access

Set tester_cidr to the CIDR the testers will access from (e.g., office IP). This allows testers to access the instance directly via the instance public IP printed in outputs.

Alternatively, testers can hit the non-production instance via its public IP + port 80.

Making the toggle idempotent & safe

This configuration does not delete or terminate instances when you toggle; it simply switches which target group receives ALB traffic.

If you set auto_demote = true, the demoted instance will be issued an AWS stop request via local-exec and aws CLI. Use with caution: this requires AWS CLI + credentials and is irreversible in the terraform run (you can start it later manually or with an automation step).

Route53

If you want a friendly DNS name, set create_route53 = true and provide hosted_zone_id and record_name. That Route53 A-alias will always point at the ALB, which in turn points to whichever target group you selected.

Improvements / production-readiness suggestions

Use Auto Scaling Groups (ASG) with desired_capacity=1 for each color for better scaling / health replacement.

Use weighted target group routing (or listener rules) for canary traffic (split traffic) before fully switching.

Add health checks, CloudWatch alarms, and lifecycle policies for safer promotions.

Use CI/CD pipeline (e.g. CodePipeline, Terraform Cloud, or GitHub Actions) to automate the toggle and testing steps.

Replace user-data pages with real application deployment (AMI baking, Packer, or CI/CD).