# Implementation guide

Region: eu-north-1 (Stockholm). This guide reconstructs the lab from screenshots and conversation; suggested settings are identified separately.

## 1. EC2 and Apache
Launch Amazon Linux 2023 in a VPC. Connect using PuTTY and a locally stored private key. Restrict SSH to your IP. For initial direct testing, permit HTTP 80 as required.
```bash
sudo dnf install -y httpd
echo 'Welcome to my AWS Cloud Project' | sudo tee /var/www/html/index.html
sudo systemctl enable --now httpd
systemctl status httpd
curl http://localhost/
```
Test the public IP in a browser. See [deployment](../screenshots/05-apache-deployment.png) and [HTTP result](../screenshots/06-ec2-website.png).

## 2. Snapshot and AMI
Create an EBS snapshot and a custom AMI of the configured server. Wait for completion/Available. AMI creation can also create backing snapshots. See [snapshot](../screenshots/02-ebs-snapshot.png) and [AMI](../screenshots/03-custom-ami.png).

## 3. Launch template
Create MyTemplate using the custom AMI, appropriate instance type and security group. See [template](../screenshots/07-launch-template.png). Use a cost-appropriate instance type for reproduction.

## 4. Load balancing
Create an instance-type HTTP:80 target group named WebApp-Target-Group. Create internet-facing WebApp-LoadBalancer in two AZs and configure HTTP:80 listener forwarding to the group. Use the same VPC. Recommended security: allow public HTTP on ALB and backend HTTP only from ALB security group. Actual rules were not captured.
See [listener](../screenshots/10-http-listener.png).

## 5. Auto Scaling
Create Auto-Scale-Group from MyTemplate across two AZs. Attach the existing target group in ASG load balancing settings. Wait for healthy registrations. Configure target tracking using average CPU utilization; choose threshold and warmup appropriate to workload. Exact policy values were not captured. The lab initially used desired 4, min 1, max 6; later captures show desired 3 and then 1, with limits 1–4. For sustained redundancy use min 2 and desired 2.
See [healthy targets](../screenshots/11-target-group-health.png) and [scaling activity](../screenshots/16-scaling-activity.png).

## 6. DNS
Create a public Route 53 hosted zone for a domain you control. Set registrar nameservers to the hosted zone's NS values. Create an A alias record to the ALB (recommended reproduction method; exact record not visible in evidence). Verify domain resolution and HTTP access. See [hosted zone](../screenshots/18-route53-hosted-zone.png) and [domain test](../screenshots/19-custom-domain-website.png).

## 7. Validation and cleanup
Verify direct HTTP, ALB HTTP, target health, DNS and scaling activity. Record results before deleting resources. See [report](project-report.md) and [cleanup](cleanup.md).
