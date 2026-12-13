# Architecture and design

```mermaid
flowchart TD
 B[Client browser] -. DNS .-> D[Route 53 public hosted zone]
 D -. resolves ALB endpoint .-> L
 B -->|HTTP 80| L[Internet-facing ALB]
 L --> G[Instance target group]
 subgraph V[VPC across two AZs]
 subgraph ASG[Auto Scaling Group - variable capacity]
 A[AZ A: EC2 + Apache]
 Z[AZ B: EC2 + Apache]
 end
 end
 G --> A
 G --> Z
 E[EBS snapshot] --> M[Custom AMI]
 M --> T[MyTemplate]
 T -. launches .-> ASG
 C[CloudWatch target tracking] -. adjusts capacity .-> ASG
```

DNS resolves the endpoint; HTTP requests travel directly from client to ALB. The ALB forwards requests to healthy targets. The ASG controls instance lifecycle and uses the launch template for repeatable deployments. CloudWatch-backed target tracking adjusts capacity.

The diagram depicts the intended multi-AZ topology, not a fixed instance count. The final captured desired capacity was one, which does not guarantee redundancy. The [original planning diagram](../screenshots/20-proposed-architecture.png) is historical and contains superseded capacity/status labels.

Recommended production changes: minimum two instances, HTTPS via ACM, backend access restricted to ALB security group, controlled failover and load tests.
