#!/bin/bash

dnf update -y
dnf install nginx -y

systemctl enable nginx
systemctl start nginx

cat <<EOF > /usr/share/nginx/html/index.html
<!DOCTYPE html>
<html>
<head>
    <title>HUG Terraform Challenge</title>
</head>
<body style="font-family: Arial; text-align:center; margin-top:50px;">
    <h1>Izuchukwu Paschal Ugwu</h1>
    <h2>HUG Lagos/Ibadan Terraform Challenge</h2>
    <p>Provisioned using Terraform 🚀</p>
</body>
</html>
EOF