FROM python:3.11-slim

WORKDIR /app

RUN pip install --no-cache-dir datasette \
    datasette-search-all \
    datasette-copyable \
    datasette-pretty-json \
    datasette-render-markdown

COPY hcida_records.db /app/hcida_records.db
COPY metadata.json /app/metadata.json
COPY static /app/static

RUN datasette inspect /app/hcida_records.db --inspect-file /app/inspect-data.json

EXPOSE 8001

CMD ["datasette", "serve", "/app/hcida_records.db", "-m", "/app/metadata.json", "--static", "static:/app/static", "--inspect-file", "/app/inspect-data.json", "--host", "0.0.0.0", "--port", "8001"]
