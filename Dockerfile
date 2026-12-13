FROM python:3.13-slim
COPY --from=ghcr.io/astral-sh/uv:0.9.10 /uv /uvx /bin/
RUN apt-get update && apt-get install -y --no-install-recommends curl unzip \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY pyproject.toml uv.lock ./
RUN uv sync --locked --no-dev
COPY . .
RUN uv run --no-sync reflex export --frontend-only --no-zip
CMD ["uv", "run", "--no-sync", "reflex", "run", "--env", "prod"]