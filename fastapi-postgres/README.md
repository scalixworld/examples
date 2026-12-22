# FastAPI + ScalixNova Postgres on Scalix Run

Zero-Dockerfile Python deployment. Scalix Build detects `requirements.txt` and `main.py` automatically.

```bash
scalix-cloud deploy .
```
Pass `DATABASE_URL` from your ScalixNova database as a runtime environment variable on your Scalix Run service.
