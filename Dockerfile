FROM python:3.12-slim-trixie@sha256:d348349087e79cfc52b4a3eda389c62ff9cee8f71f01cafb9e0f4e3e7eb70c14

WORKDIR /app

COPY requirements.txt .

RUN python -m pip install --no-cache-dir \
    --require-hashes \
    -r requirements.txt

COPY app/ ./app/

ENV HOME=/home/secureflow
RUN install -d -m 700 -o 10001 -g 10001 "$HOME"

USER 10001:10001

EXPOSE 5000

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app.app:app"]