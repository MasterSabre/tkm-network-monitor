FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt && useradd -m service && chown service /app
COPY monitor.py index.html ./
USER service
CMD ["python","-m","uvicorn","monitor:app","--host","0.0.0.0"]
