# Dockerfile
FROM python:3.11-slim
ENV PYTHONUNBUFFERED 1
ENV PYTHONDONTWRITEBYTECODE 1

ENV DJANGO_SETTINGS_MODULE=uplift_360.settings

WORKDIR /app
# Install system dependencies needed for some Python packages
RUN apt-get update && apt-get install -y \
    build-essential \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*
# Install dependencies
COPY requirements.txt /app/

# Upgrade pip first to avoid the "notice" in your logs
RUN pip install --upgrade pip
RUN pip install -r requirements.txt


COPY . /app/