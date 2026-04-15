# ── Stage 1: builder ─────────────────────────────────────────
FROM python:3.14-slim AS builder

RUN pip install uv

WORKDIR /app

COPY free-claude-code/pyproject.toml free-claude-code/uv.lock ./

RUN uv sync --no-dev --frozen --no-install-project --python python3.14

# ── Stage 2: runtime ─────────────────────────────────────────
FROM python:3.14-slim AS runtime

WORKDIR /app

COPY --from=builder /app/.venv /app/.venv
COPY free-claude-code/ .

ENV PATH="/app/.venv/bin:$PATH"

EXPOSE 8082

CMD ["uvicorn", "server:app", "--host", "0.0.0.0", "--port", "8082"]