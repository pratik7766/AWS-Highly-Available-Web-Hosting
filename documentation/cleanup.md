# AWS resource cleanup

The author reported terminating resources after testing. Full billing cleanup was not independently verified.

- Delete the Auto Scaling Group before terminating its managed instances to prevent replacement launches.
- Terminate remaining lab EC2 instances.
- Delete the Application Load Balancer and unused target group.
- Deregister the lab AMI and delete unneeded EBS snapshots and volumes.
- Release unused Elastic IPs; remove unused launch templates and lab alarms.
- Remove obsolete DNS records and delete the hosted zone only if no longer needed.
- Review AWS Billing and Cost Explorer for remaining charges.

Preserve shared resources and domains used elsewhere.
