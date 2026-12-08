FROM python:3.12-alpine
RUN adduser -D -u 10001 appuser
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . /app
USER appuser
EXPOSE 4000
CMD ["python", "main.py"]
