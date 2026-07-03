"""Minimal FastAPI app — scaffolding only, no business logic yet."""

from fastapi import FastAPI

app = FastAPI(title="demo-api", version="0.0.0")


@app.get("/health")
async def health() -> dict[str, str]:
    """Liveness probe."""
    return {"status": "ok"}
