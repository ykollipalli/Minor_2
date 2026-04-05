Minor Project – 2: Deploying Scalable Frontend & Backend on ECS Fargate with Load Balancing and Auto Scaling

1. Application Overview

This project demonstrates a highly available, containerized, serverless web application deployed on AWS. The system utilizes a modern Python stack consisting of a Flask Frontend app serving HTML templates, and a FastAPI Backend for lightning-fast API responses. Both components are containerized using lightweight Python "slim" Docker images and deployed independently to AWS Elastic Container Service (ECS) using the serverless Fargate launch type.

To ensure high availability and proper traffic routing, an Application Load Balancer (ALB) manages all incoming HTTP requests. Using path-based routing, the ALB directs default traffic (/*) to the Flask Frontend and API requests (/api/*) to the FastAPI Backend. The architecture also implements Target Tracking Auto Scaling via Amazon CloudWatch to dynamically adjust running tasks (between 1 and 2) based on CPU utilization.

2. Architecture Diagram

graph TD
    Internet([Internet / Users]) -->|HTTP:80| ALB[Application Load Balancer]
    
    subgraph VPC [AWS VPC]
        ALB -->|Path /*| TG_Front[Target Group: Frontend]
        ALB -->|Path /api/*| TG_Back[Target Group: Backend]
        
        subgraph ECS_Cluster [ECS Fargate Cluster]
            TG_Front --> Fargate_Front[Frontend Task - Flask]
            TG_Back --> Fargate_Back[Backend Task - FastAPI]
        end
    end


(Note: The above diagram is built using Mermaid syntax. A visual graphic screenshot should also be attached in the final submission).

3. Deployment Steps

Step 1: Containerization and Amazon ECR

Navigate to Amazon ECR and create two private repositories: ecs-frontend and ecs-backend.

Authenticate Docker with your AWS account using the AWS CLI.

Build the frontend and backend Docker images locally using their respective Dockerfiles.

Tag and push both images to their respective ECR repositories.

Step 2: Application Load Balancer (ALB) & Target Groups Setup

Go to EC2 > Target Groups and create two target groups (Target Type: IP - required for awsvpc/Fargate):

frontend-tg (Port 80)

backend-tg (Port 3000, Health check path: /health)

Go to EC2 > Load Balancers and create a new Application Load Balancer.

Map the ALB to public subnets. Create a Security Group for the ALB allowing inbound HTTP (Port 80) from 0.0.0.0/0.

Configure Listener Rules on Port 80:

Rule 1: IF Path is /api/* THEN Forward to backend-tg.

Default Action: Forward to frontend-tg.

Step 3: ECS Task Definitions

Go to ECS > Task Definitions and create a new Task Definition for the Backend:

Launch type: Fargate.

Network Mode: awsvpc.

Add Container: Select the ecs-backend ECR Image URI, set container port to 3000.

Create a second Task Definition for the Frontend:

Add Container: Select the ecs-frontend ECR Image URI, set container port to 80.

Step 4: ECS Cluster and Services

Create a new ECS Cluster (Networking only/Fargate).

Create the Backend Service:

Select the Backend Task Definition.

Desired Tasks: 1.

Networking: Select VPC, Subnets, and create a Security Group allowing Port 3000 only from the ALB Security Group.

Load Balancing: Attach to ALB, select backend-tg.

Create the Frontend Service:

Select the Frontend Task Definition.

Desired Tasks: 1.

Networking: Create a Security Group allowing Port 80 only from the ALB Security Group.

Load Balancing: Attach to ALB, select frontend-tg.

Step 5: Auto Scaling Configuration

Update both the Frontend and Backend ECS Services.

Navigate to the Service Auto Scaling section.

Configure Service Auto Scaling:

Minimum number of tasks: 1

Maximum number of tasks: 2

Policy Type: Target Tracking Scaling Policy.

ECS Service Metric: ECSServiceAverageCPUUtilization.

Target Value: 70%.

4. How to Trigger Auto Scaling for Demonstration

Because the provided Python applications are extremely lightweight, normal browser usage will not generate enough CPU load to hit the 70% threshold. To demonstrate auto-scaling in action for your project submission, use one of the following methods:

Method A: Artificial Load Testing (Recommended)
Use a load generation tool like Apache Benchmark (ab) to flood the backend with thousands of requests, artificially spiking the CPU.
Run the following command from your local terminal (ensure ab is installed):

ab -n 100000 -c 500 http://<YOUR-ALB-DNS>/api/message


This sends 100,000 requests with 500 concurrent connections. Monitor your ECS Service events tab to watch the second task spin up.

Method B: Lower the Scaling Threshold
Temporarily edit the Target Tracking Auto Scaling Policy in your ECS Service:

Change the CPU Target Value from 70% to 5% or 10%.

Refresh your application in the browser repeatedly (or hold down Ctrl+R / Cmd+R).

The lower threshold will be breached much faster, triggering the scale-out action.

5. AI Prompts Used for Code Generation

As per the project requirements, AI tools were utilized to accelerate the coding process. The following prompts were used:

Prompt 1 (Backend): "Create a simple Python FastAPI backend application that exposes exactly one API endpoint at /api/message and a /health endpoint. The endpoint should return a JSON response containing a success message and a timestamp. Include a requirements.txt and a Dockerfile based on python:3.11-slim running uvicorn on port 3000."

Prompt 2 (Frontend): "Write a lightweight Flask frontend application. It should serve a single HTML template. The HTML should have a clean UI with a button that makes a fetch request to the relative path /api/message and displays the JSON result. Provide a requirements.txt and a Dockerfile using python:3.11-slim with gunicorn serving on port 80."

6. Challenges Faced & Resolutions

ALB Health Check Failures for Backend: Initially, the target group health check was routing to / on the backend port 3000, causing a 404 error and continuous task draining. Resolution: A dedicated /health route was added to main.py returning a 200 OK status, and the target group was updated to poll this path.

CORS (Cross-Origin Resource Sharing) Errors: When the frontend attempted to fetch data directly using the Backend's private IP, the browser blocked the request. Resolution: Implemented a single ALB with path-based routing. Because the browser calls /api/message on the same domain (the ALB's DNS), CORS issues were completely bypassed.

Security Group Configurations: Tasks were failing to register because the ECS Security Groups did not allow traffic from the ALB. Resolution: Configured "Least Privilege" by explicitly allowing inbound traffic to the Frontend SG (Port 80) and Backend SG (Port 3000) only if the source was the ALB's specific Security Group ID.

7. Screenshots (Deliverables Placeholder)

(Insert screenshots here for your final submission)

ECS Cluster and Services:
[Screenshot of ECS dashboard showing active cluster and two running services]

Task Definitions:
[Screenshot of the Task Definitions list showing frontend and backend revisions]

ALB Configuration:
[Screenshot of ALB listeners showing path routing rules]

Target Groups:
[Screenshot of Target groups showing 'Healthy' registered targets]

Auto Scaling Setup & Triggering:
[Screenshot of ECS Service auto-scaling policy, OR a screenshot of the ECS Events tab showing "has reached a steady state" after scaling up to 2 tasks due to an alarm]

Running Application:
[Screenshot of the Web Browser accessing the ALB DNS URL, displaying the UI and the fetched message]