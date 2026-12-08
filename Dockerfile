FROM python:3.14-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt
# --no-cache-dir — Prevents pip from storing its download cache, helping keep the image smaller.

COPY app.py .
COPY templates/ templates/

EXPOSE 8000

# Run FastAPI on port 8000 and allow it to receive requests from outside the container.
CMD ["uvicorn", "app:app", "--reload", "--host", "0.0.0.0", "--port", "8000"]