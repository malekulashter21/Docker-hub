# Taking python as my base image 
FROM python:3.11-slim
#set working directory
WORKDIR  /app
#Copy the requirement and install the flask 
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
#copy the app.py
COPY app.py .
# Expose the port
EXPOSE 5000
# Run Flask app
CMD ["python", "app.py"]
