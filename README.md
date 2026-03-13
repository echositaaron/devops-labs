# DevOps Labs - Full Stack Application

A Java Spring Boot + HTML/JS application for AWS DevOps CI/CD pipeline labs.

## Architecture
- **Backend**: Java Spring Boot REST API
- **Frontend**: HTML/JavaScript
- **CI/CD**: AWS CodePipeline, CodeBuild, CodeDeploy

## Pipeline Stages
1. Source (GitHub)
2. Build (CodeBuild)
3. Deploy-DEV
4. Manual Approval (UAT)
5. Deploy-UAT
6. Manual Approval (PROD)
7. Deploy-PROD
