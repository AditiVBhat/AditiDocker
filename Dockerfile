FROM python:3.11-slim
WORKDIR /aditi
COPY aditi.py .
CMD ["python", "aditi.py"]
