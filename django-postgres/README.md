# Django + Gunicorn on Scalix Run

Scalix Build detects `requirements.txt` + `wsgi.py` and starts `gunicorn wsgi:app --bind 0.0.0.0:$PORT` automatically.

```bash
scalix-cloud deploy .
```
Set `DJANGO_SECRET_KEY` and `DATABASE_URL` via Scalix Run service environment variables.
