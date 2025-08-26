# Use an official Python runtime as a parent image
FROM python:3.11-slim

# Set the working directory in the container
WORKDIR /usr/src/app

# Copy the application's code into the container
COPY . .

# Install any needed packages specified in pyproject.toml
RUN pip install --no-cache-dir -e .

# Expose port 8080 for Cloud Run
EXPOSE 8080

# Run the application
CMD ["uvicorn", "gmail_agent.main:app", "--host", "0.0.0.0", "--port", "8080"]
