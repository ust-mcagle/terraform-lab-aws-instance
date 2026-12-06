#!/bin/bash
# EC2 User Data: install and start Apache, and serve a page showing which server answered.
# Replace with your CloudFormation-assignment script if you prefer (Amazon Linux 2023 uses dnf).
dnf install -y httpd
systemctl enable --now httpd
echo "<h1>Hello from $(hostname -f)</h1>" > /var/www/html/index.html
