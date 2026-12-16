FROM docker.io/library/python:3.11-slim
WORKDIR /app
COPY calculatpr.py .
COPY batch_calculator.py .
COPY batch_runner .