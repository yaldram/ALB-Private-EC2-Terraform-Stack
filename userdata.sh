#!/bin/bash
yum update -y
amazon-linux-extras install nginx1 -y
systemctl start nginx
systemctl enable nginx

# Get Instance ID and IP
INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id)
PRIVATE_IP=$(curl -s http://169.254.169.254/latest/meta-data/local-ipv4)

# Create a simple HTML page with instance info
cat <<EOF > /usr/share/nginx/html/index.html
<!DOCTYPE html>
<html>
<head>
    <title>Node.js API Infrastructure</title>
    <style>
        body { font-family: sans-serif; text-align: center; padding: 50px; }
        .container { border: 1px solid #ddd; padding: 20px; border-radius: 5px; display: inline-block; }
        h1 { color: #333; }
        p { color: #666; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Hello from AWS!</h1>
        <p>This request was handled by:</p>
        <p><strong>Instance ID:</strong> $INSTANCE_ID</p>
        <p><strong>Private IP:</strong> $PRIVATE_IP</p>
    </div>
</body>
</html>
EOF