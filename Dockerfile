FROM python:3.12-slim

# Install system deps
RUN apt-get update && apt-get install -y git curl && rm -rf /var/lib/apt/lists/*

# Install uv
RUN pip install uv

# Clone the repo
RUN git clone https://github.com/Alishahryar1/free-claude-code.git /app

WORKDIR /app

# Install project dependencies
RUN uv sync

EXPOSE 8082

CMD ["uv", "run", "uvicorn", "server:app", "--host", "0.0.0.0", "--port", "8082"]