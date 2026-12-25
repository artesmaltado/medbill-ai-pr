FROM python:3.11-slim

WORKDIR /app

COPY medbill_b64_*.txt /tmp/

RUN python3 -c "import glob, base64, zipfile; data = b''.join(open(p, 'rb').read() for p in sorted(glob.glob('/tmp/medbill_b64_*.txt'))); open('/tmp/app.zip', 'wb').write(base64.b64decode(data)); zipfile.ZipFile('/tmp/app.zip').extractall('/app')" \
    && rm -f /tmp/app.zip /tmp/medbill_b64_*.txt \
    && if [ -f /app/data/medbill_mvp.db.gz ]; then gunzip -f /app/data/medbill_mvp.db.gz; fi

ENV PYTHONUNBUFFERED=1
ENV PORT=8080

EXPOSE 8080

CMD ["python3", "-m", "backend.stdlib_server"]
