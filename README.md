# AWS Highly Available Web Hosting

Hands-on cloud infrastructure lab by Pratik Bangadkar | December 2026

**Status:** Implemented and tested; resources decommissioned after testing (reported by author).

## Overview
Deployed a static Apache website on Amazon Linux 2023 in Stockholm (eu-north-1), using a reusable AMI, EC2 Auto Scaling, an Application Load Balancer and Route 53 custom-domain DNS.

## Architecture
```mermaid
flowchart TD
 U[Browser] -. DNS lookup .-> R[Route 53]
 U -->|HTTP 80| L[Application Load Balancer]
 R -. DNS resolution .-> L
 L --> T[Target Group]
 subgraph V[VPC - two Availability Zones]
 subgraph A[Auto Scaling Group]
 E1[EC2 Apache - AZ A]
 E2[EC2 Apache - AZ B]
 end
 end
 T --> E1
 T --> E2
 S[EBS snapshot] --> M[Custom AMI]
 M --> LT[Launch Template]
 LT -. instance configuration .-> A
 C[CloudWatch target tracking] -. scaling .-> A
```
Logical design: instance count varies with capacity; two instances are illustrative, not a claim of continuous redundancy.

## Technologies
EC2, EBS, AMI, Launch Templates, Elastic Load Balancing, EC2 Auto Scaling, CloudWatch, Route 53, Amazon Linux 2023, Apache HTTP Server, PuTTY, Bash, GitHub.

## Results
| Test | Observed result |
|---|---|
| Direct EC2 HTTP access | Website displayed |
| ALB HTTP listener | Forwarded to target group |
| Target health | 3/3 healthy at captured test |
| Auto Scaling | Successful alarm-triggered scale-in |
| Custom domain | Website displayed over HTTP |

## Documentation
- [Implementation guide](documentation/project-steps.md)
- [Project report](documentation/project-report.md)
- [Architecture and design](architecture/README.md)
- [Screenshot evidence index](screenshots/README.md)
- [Cleanup checklist](documentation/cleanup.md)
- [Apache installation script](scripts/install-webserver.sh)
- [Website source](website/index.html)

## Limitations and lessons
The target group initially had no registered targets; attaching it to the ASG resolved the issue. Capacity later reached one instance, so continuous multi-AZ redundancy was not established. Scale-out under controlled load, failover, exact CPU threshold and HTTPS were not independently verified. For production, use minimum two instances across AZs, ACM TLS, restricted security groups and monitoring.

This is a historical lab, not a live service. Screenshots are historical evidence; review and redact account identifiers, IP addresses and key metadata before public sharing.
