#!/bin/bash
echo "ValidateService: Checking health..."
sleep 15
curl -s http://localhost:8080/api/health | grep -q "UP" && echo "Backend OK" || exit 1
curl -s http://localhost | grep -q "DevOps" && echo "Frontend OK" || exit 1
echo "Validation successful!"
