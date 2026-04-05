# Minor Project – 2 [Deploying Scalable Frontend & Backend on ECS Fargate with Load Balancing and Auto Scaling]
## Objective :
Design and deploy a using a fully managed serverless container platform with *automatic scaling* and *load distribution*.

The system must use:

1. Amazon ECS (with Fargate launch type)
2. AWS Fargate
3. Application Load Balancer
4. Amazon CloudWatch

## Problem Statement :
Modern applications must be scalable, highly available, and containerized.
Your task is to:

1. Build a simple (you may generate code using AI tools).
2. Containerize both applications using Docker.
3. Deploy containers on ECS Fargate.
4. Configure an Application Load Balancer (ALB) to distribute incoming traffic.

## Implement for the services:

- Minimum tasks: 1
- Maximum tasks: 2

## Architecture Overview :

- ALB routes traffic to frontend
- Frontend communicates with backend via API
- ECS manages container lifecycle
- Auto scaling adjusts number of running tasks

## Functional Requirements:
The system must-

1. Host a working frontend (HTML/React/basic UI)
2. Backend should expose at least one API (e.g., /api/message)
3. Frontend should call backend API and display response
4. Use Docker for containerization
5. Deploy using ECS Fargate (no EC2)
6. Configure ALB with proper target groups
7. Enable auto scaling (min: 1, max: 2)
8. Ensure application is publicly accessible via ALB DNS

### AI Usage Requirement (Important):
Students are encouraged to -

- Use AI tools (e.g., ChatGPT or similar) to generate:
- Frontend code
- Backend code
- Dockerfiles

However, Students must  the generated code.

## Security & Configuration Requirements:

- Use proper (only required ports open)
- Use separate task definitions for frontend and backend
- Store environment variables securely (if used)
- Follow least privilege IAM roles

## Deliverables:
Students must submit-

- Architecture Diagram
- Source Code:
    1. Frontend
    2. Backend
- Dockerfiles
- Screenshots of:
    1. ECS cluster and services
    2. Task definitions
    3. ALB configuration
    4. Target groups
    5. Auto scaling setup
    6. Running application (browser output)

### README Document including:

1. Application overview
2. Deployment steps
3. AI prompts used for code generation

### Challenges faced

