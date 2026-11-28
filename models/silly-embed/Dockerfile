FROM python:3.12-slim
RUN pip install --no-cache-dir pandas==2.2.3 anndata==0.11.4
COPY embed.py /app/embed.py
ENTRYPOINT ["python", "-u", "/app/embed.py"]
