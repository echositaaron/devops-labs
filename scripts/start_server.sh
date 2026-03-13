#!/bin/bash
echo "ApplicationStart: Starting services..."
systemctl enable devops-app nginx
systemctl start devops-app nginx
