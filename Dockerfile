FROM python:3.11-slim as builder

WORKDIR /app

# Install build essentials if any C-based dependencies need compiling
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential gcc && \
    rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
# Install to a local path to keep image lean
RUN pip install --user --no-cache-dir -r requirements.txt

# Final Stage
FROM python:3.11-slim
WORKDIR /app

# Copy only the installed dependencies from the builder
COPY --from=builder /root/.local /root/.local
COPY ./app /app/app

# Ensure scripts in .local/bin are usable
ENV PATH=/root/.local/bin:$PATH
ENV PYTHONPATH=/app

EXPOSE 8000

# Using Gunicorn with Uvicorn workers for production stability
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000", "--workers", "4"]