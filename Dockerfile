FROM docker.io/library/python:3.11-slim
WORKDIR /app
COPY calculator.py .
COPY batch_calculator.py .
COPY batch_runner.py .
RUN touch input.csv . 
RUN touch output.csv
CMD ["python", "batch_runner.py","input.csv", "output.csv"]
