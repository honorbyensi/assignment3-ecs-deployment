Diabetes Risk Predictor

The project illustrates how you can containerize a Streamlit-based machine learning application using Docker, upload it to Amazon ECR, and deploy it using Amazon ECS (Fargate).
Through an interface in Streamlit, the app visualizes a diabetes dataset interactively, created in the previous assignment.
And to access the app you must be able to login in using a username and password.
Username: honor
Password: 2002


How to Run the App Locally
Install dependencies:
pip install -r requirements.txt

Run the app:
streamlit run app.py

This will open the app at:
http://localhost:8501

Docker Commands Used
Build image for ECS
docker buildx build --platform linux/amd64 -t assignment3:latest .

Tag the image
docker tag assignment3:latest 944938119635.dkr.ecr.ca-central-1.amazonaws.com/assignment3:latest

Push the image to ECR
docker push 944938119635.dkr.ecr.ca-central-1.amazonaws.com/assignment3:latest


AWS ECS Deployment Steps Completed

Here is exactly what was done:

1. Created an ECR repository

- Used to store the Docker image.

2. Built + pushed Docker image

- Pushed using the commands above.

3. Created ECS Cluster

- Fargate-only

- Default VPC

- Public subnets

4. Used Task Definition

- Image: ECR image

- Port: 8501

5. Ran a Fargate Task

- Public IP enabled

- Security group allowed ports 80 and 8501

- Selected all public subnets

6. App was accessible at
(http://99.79.73.49:8501/)


Author
Honor Byensi
Durham College – Honours Bachelor of Artificial Intelligence