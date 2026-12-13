FROM python:3.11-slim

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    openssh-client \
    sshpass \
    curl \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt requirements.yml ./

RUN pip install --no-cache-dir -r requirements.txt \
    ansible-core==2.18.6 paramiko

RUN ansible-galaxy collection install -r requirements.yml

COPY src/ ./src/
COPY inventories/ ./inventories/
COPY playbooks/ ./playbooks/

RUN mkdir -p /app/data/backups /app/logs

EXPOSE 8000

CMD ["uvicorn", "src.app:app", "--host", "0.0.0.0", "--port", "8000"]
