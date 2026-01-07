FROM python:3.12-slim

WORKDIR /app

# 1. Install system dependencies
RUN apt-get update && apt-get install -y \
    gcc \
    g++ \
    && rm -rf /var/lib/apt/lists/*

# 2. Setup a non-root user (Required for Hugging Face security)
RUN useradd -m -u 1000 user
USER user
ENV PATH="/home/user/.local/bin:$PATH"

# 3. Copy dependencies first
COPY --chown=user requirements.txt .
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# 4. Copy the rest of the application
COPY --chown=user . .

# 5. Hugging Face specific port configuration
# We use 7860 because it is the default HF health check port
EXPOSE 7860

# 6. Use Uvicorn to keep the app alive and healthy
# Replace 'app:app' with 'your_filename:your_fastapi_variable_name'
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "7860"]