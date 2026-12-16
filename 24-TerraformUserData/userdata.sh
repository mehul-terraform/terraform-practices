#!/bin/bash

# Update packages
dnf update -y

# Install Apache
dnf install -y httpd

# Start and enable Apache
systemctl start httpd
systemctl enable httpd

# Create website content
cat <<EOF > /var/www/html/index.html
<html>
<head>
    <title>Terraform User Data</title>
</head>
<body>
    <h1>Welcome to Terraform User Data!</h1>
    <h2>Apache Web Server Installed Successfully</h2>
    <p>EC2 instance configured automatically using Terraform.</p>
</body>
</html>
EOF