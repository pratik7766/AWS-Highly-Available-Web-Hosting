# AWS Highly Available Web Hosting

A hands-on AWS mini-project to deploy a web server on EC2 and progressively build a highly available, automatically scaling web application.

## Planned architecture

Route 53 (optional custom domain) → Application Load Balancer → Target Group → Auto Scaling Group → EC2 web-server instances.

Amazon CloudWatch metrics and alarms will be used to observe CPU utilization and scaling activity.

## Repository structure

```text
.
├── architecture/       # Architecture diagrams
├── documentation/      # Setup notes and implementation steps
├── screenshots/        # Evidence from AWS Console and tests
├── scripts/            # EC2 web-server installation scripts
└── website/            # Static website files
```

## Implementation roadmap

- [ ] Launch an EC2 instance and configure Apache.
- [ ] Create a custom website and verify HTTP access.
- [ ] Create an EBS snapshot and a custom AMI.
- [ ] Create a Launch Template from the custom AMI.
- [ ] Configure an Application Load Balancer and Target Group.
- [ ] Create an Auto Scaling Group and attach the Target Group.
- [ ] Configure a target-tracking scaling policy.
- [ ] Optionally connect a domain using Route 53.
- [ ] Add architecture diagrams, screenshots, and test results.

## Cost and security notes

AWS resources may incur charges. Use the AWS Pricing Calculator, monitor billing, and delete resources when finished. Do not commit AWS credentials, private keys, account IDs, or other secrets to this repository.

## Project status

**Status:** Initial structure created; implementation not yet deployed.
