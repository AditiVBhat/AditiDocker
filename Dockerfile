FROM python:3.11-slim
WORKDIR /app
COPY aditi.py .
CMD ["python", "aditi.py"]
