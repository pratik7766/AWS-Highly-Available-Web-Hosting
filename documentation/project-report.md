# Project report — AWS Highly Available Web Hosting

**Author:** Pratik Bangadkar  
**Date:** December 2026  
**Environment:** Educational AWS lab, eu-north-1

## Executive summary
The project demonstrates deployment of a static Apache web application, reusable machine images, load balancing, automatic instance lifecycle management and custom-domain DNS. Browser tests confirmed direct EC2, ALB and domain HTTP access. Three healthy targets were captured, and scaling activity recorded successful automatic scale-in. Resources were subsequently terminated/decommissioned as reported by the author; full billing cleanup has not been independently verified.

## Objectives
- Deploy a Linux web server and validate HTTP connectivity.
- Reuse server configuration through a custom AMI and launch template.
- Route requests through an ALB and integrate its target group with Auto Scaling.
- Observe scaling behavior and configure custom-domain DNS.

## Implementation and evidence
| Stage | Evidence |
|---|---|
| Compute and storage | [EC2](../screenshots/01-ec2-instances.png), [snapshot](../screenshots/02-ebs-snapshot.png), [AMI](../screenshots/03-custom-ami.png) |
| Application | [Apache deployment](../screenshots/05-apache-deployment.png), [direct test](../screenshots/06-ec2-website.png) |
| Repeatable launch | [Launch template](../screenshots/07-launch-template.png) |
| Load balancing | [ALB](../screenshots/09-load-balancer.png), [listener](../screenshots/10-http-listener.png), [health](../screenshots/11-target-group-health.png) |
| Scaling | [ASG](../screenshots/14-auto-scaling-group.png), [capacity](../screenshots/15-auto-scaling-capacity.png), [activity](../screenshots/16-scaling-activity.png) |
| DNS | [Hosted zone](../screenshots/18-route53-hosted-zone.png), [domain test](../screenshots/19-custom-domain-website.png) |

## Troubleshooting
Initially the target group contained zero targets despite running ASG instances. The target group was attached to the ASG; subsequent evidence showed three healthy targets and successful ALB access. Earlier four-instance capacity and later three-target count were captured at different stages. Activity history shows subsequent scale-in; a simultaneous four-versus-three mismatch was not independently established.

## Results and limitations
Direct HTTP, ALB HTTP, domain HTTP and target health were demonstrated. Alarm-triggered scale-in was observed. Exact CPU target and warmup, controlled scale-out, load distribution measurements, failover and HTTPS were not verified. Final desired capacity one is not continuously highly available.

## Security and cost
Use least-privilege security groups, SSH restricted to administrator IP, TLS for production and no committed private keys. Review historical screenshots for identifiers. EC2, ALB, EBS, public IPv4 and Route 53 may incur costs; see [cleanup](cleanup.md).

## Conclusion
The lab demonstrates foundational AWS infrastructure integration and troubleshooting. Production readiness requires sustained redundancy, TLS and additional resilience testing.
