FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

# Create a dedicated non-root user
RUN addgroup --system app && adduser --system --ingroup app app

COPY --chown=app:app app/ ./app/

ENV PORT=8080
ENV APP_ENV=production

EXPOSE 8080

# Run application as non-root user
USER app

CMD ["sh", "-c", "gunicorn --bind 0.0.0.0:${PORT} app.app:app"]
