# Use the official Python slim image
FROM python:3.11-slim

# Set the working directory
WORKDIR /app

# Copy requirements and install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the application code
COPY index.html templates/.
COPY main.py .

# Expose port 80 for the frontend target group
EXPOSE 80

# Use Gunicorn as a production WSGI server to run Flask
CMD ["gunicorn", "--bind", "0.0.0.0:80", "main:app"]