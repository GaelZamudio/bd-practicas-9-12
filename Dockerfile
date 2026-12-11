FROM python:3.13-slim
ENV PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY base ./base
COPY docker ./docker
COPY practica6-8 ./practica6-8
COPY practica9-12 ./practica9-12
ENTRYPOINT ["python", "practica9-12/scripts/ejecutar.py"]
CMD ["desarrollo"]
