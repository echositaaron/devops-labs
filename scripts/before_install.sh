#!/bin/bash
echo "BeforeInstall: Cleaning up..."
systemctl stop devops-app || true
rm -rf /var/www/devops-app/*
yum install -y java-17-amazon-corretto nginx || true
