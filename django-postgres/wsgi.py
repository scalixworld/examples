import os
from django.conf import settings
from django.core.wsgi import get_wsgi_application
from django.http import JsonResponse
from django.urls import path

if not settings.configured:
    settings.configure(
        DEBUG=False,
        SECRET_KEY=os.getenv("DJANGO_SECRET_KEY", "change-me-in-service-env"),
        ALLOWED_HOSTS=["*"],
        ROOT_URLCONF=__name__,
    )


def health(_request):
    return JsonResponse({"status": "ok", "database_configured": bool(os.getenv("DATABASE_URL"))})


urlpatterns = [path("health", health), path("", health)]
app = get_wsgi_application()
application = app
