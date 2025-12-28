FROM python:3.10-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY data ./data
COPY notebooks ./notebooks
COPY outputs ./outputs

CMD ["python", "-c", "print('Docker container ready. Run notebooks manually or convert to scripts for automation.')"]
