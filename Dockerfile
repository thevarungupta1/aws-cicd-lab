FROM python:3.11-slim

WORKDIR /app

COPY app/requirements.txt .

RUN pip install -r requirements.txt

COPY app/ .

ENV APP_VERSION=v1

EXPOSE 8080

CMD ["python", "app.py"]
