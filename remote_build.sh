uv sync --locked --no-dev
rm -rf public
uv run --no-sync reflex init
uv run --no-sync reflex export --frontend-only
unzip frontend.zip -d public
rm -f frontend.zip
