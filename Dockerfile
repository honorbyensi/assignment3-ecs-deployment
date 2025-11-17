# Use a lightweight Python base image
FROM python:3.10-slim

# Set working directory inside the container
WORKDIR /app

# Copy requirements first (for caching)
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy everything else
COPY . .

# Expose Streamlit's default port
EXPOSE 8501

# Start Streamlit when the container runs
CMD ["streamlit", "run", "app.py", "--server.port=8501", "--server.address=0.0.0.0"]
