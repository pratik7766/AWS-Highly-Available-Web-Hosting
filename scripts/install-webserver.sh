#!/bin/bash
sudo -i
yum install httpd -y
systemctl start httpd
systemctl enable httpd
echo "<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>AWS Highly Available Web Hosting</title>
</head>
<body>
  <main>
    <h1>Welcome to my AWS web hosting project</h1>
    <p>This website will be hosted on Amazon EC2 and served through an Application Load Balancer.</p>
    <p>Project status: Under development.</p>
  </main>
</body>
</html>" > /var/www/html/index.html
systemctl restart httpd
