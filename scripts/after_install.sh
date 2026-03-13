#!/bin/bash
echo "AfterInstall: Setting permissions..."
chown -R ec2-user:ec2-user /var/www/devops-app
chmod -R 755 /var/www/devops-app

cat > /etc/systemd/system/devops-app.service << 'SERVICE'
[Unit]
Description=DevOps Demo App
After=network.target

[Service]
Type=simple
User=ec2-user
WorkingDirectory=/var/www/devops-app
ExecStart=/usr/bin/java -jar /var/www/devops-app/*.jar
Restart=always

[Install]
WantedBy=multi-user.target
SERVICE

cat > /etc/nginx/conf.d/devops-app.conf << 'NGINX'
server {
    listen 80;
    root /var/www/devops-app;
    index index.html;
    location / { try_files $uri $uri/ /index.html; }
    location /api { proxy_pass http://localhost:8080; }
}
NGINX

systemctl daemon-reload
