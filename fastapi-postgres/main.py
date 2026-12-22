import os
import uvicorn
from fastapi import FastAPI

app = FastAPI(title="Scalix FastAPI Starter")


@app.get("/health")
def health():
    return {"status": "ok", "database_configured": bool(os.getenv("DATABASE_URL"))}


@app.get("/")
def root():
    return {"message": "Hello from FastAPI on Scalix Run"}


if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=int(os.getenv("PORT", "8000")))
