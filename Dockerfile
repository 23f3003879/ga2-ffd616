FROM python:3.11-slim

# Create non-root user
RUN useradd -m -u 1000 appuser
USER appuser

ENV APP_PORT=7239
EXPOSE 7239

WORKDIR /home/appuser/app
COPY . .

RUN pip install --no-cache-dir -r requirements.txt

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "7239"]
