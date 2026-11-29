# Dockerfile for the News Application
FROM python:3.14-slim

# don't make .pyc files and show print() output straight away
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

# tools needed to install mysqlclient
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc pkg-config default-libmysqlclient-dev \
    && rm -rf /var/lib/apt/lists/*

# install the packages first so Docker can cache this step
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# only copy the code (not venv or the .env file)
COPY manage.py .
COPY news ./news
COPY news_project ./news_project

EXPOSE 8000

# make the SQLite tables, then start the server
CMD ["sh", "-c", "python manage.py migrate && python manage.py runserver 0.0.0.0:8000"]
