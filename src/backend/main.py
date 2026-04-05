from fastapi import FastAPI
from datetime import datetime

app = FastAPI()

# Expose the API endpoint required by the problem statement
@app.get("/api/message")
def get_message():
    return {
        "status": "success",
        "message": "Hello from the FastAPI Backend running on ECS Fargate!",
        "serverTime": datetime.utcnow().isoformat() + "Z"
    }

# Health check endpoint for ALB
@app.get("/health")
def health_check():
    return {"status": "OK"}