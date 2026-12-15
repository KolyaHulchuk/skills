#!/usr/bin/env bash
set -euo pipefail
mkdir -p config accounts/migrations notes/migrations docs
cat > pyproject.toml <<'EOF'
[project]
name = "notes"
version = "0.1.0"
requires-python = ">=3.12"
dependencies = ["django>=6.0", "psycopg[binary]>=3.2"]
EOF
cat > docs/overview.md <<'EOF'
# Notes

A note-taking web app. People sign up with an email address and keep private notes. Each note has a
title and a body and belongs to the user who created it.
EOF
touch config/__init__.py accounts/__init__.py accounts/migrations/__init__.py notes/__init__.py notes/migrations/__init__.py
cat > config/settings.py <<'EOF'
import os

SECRET_KEY = os.environ["SECRET_KEY"]
DEBUG = False
ALLOWED_HOSTS = os.environ.get("ALLOWED_HOSTS", "").split(",")
INSTALLED_APPS = [
    "django.contrib.auth",
    "django.contrib.contenttypes",
    "django.contrib.sessions",
    "accounts",
    "notes",
]
AUTH_USER_MODEL = "accounts.User"
ROOT_URLCONF = "config.urls"
DATABASES = {
    "default": {
        "ENGINE": "django.db.backends.postgresql",
        "NAME": os.environ["DB_NAME"],
        "USER": os.environ["DB_USER"],
        "PASSWORD": os.environ["DB_PASSWORD"],
        "HOST": os.environ["DB_HOST"],
    }
}
USE_TZ = True
EOF
cat > config/urls.py <<'EOF'
from django.urls import include, path

urlpatterns = [path("notes/", include("notes.urls"))]
EOF
cat > accounts/models.py <<'EOF'
from django.contrib.auth.models import AbstractUser
from django.db import models


class User(AbstractUser):
    email = models.EmailField(unique=True)

    USERNAME_FIELD = "email"
    REQUIRED_FIELDS = ["username"]
EOF
cat > notes/models.py <<'EOF'
from django.conf import settings
from django.db import models


class Note(models.Model):
    owner = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.CASCADE, related_name="notes")
    title = models.CharField(max_length=200)
    body = models.TextField()
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)
EOF
cat > notes/urls.py <<'EOF'
from django.urls import path

from notes import views

app_name = "notes"
urlpatterns = [
    path("", views.note_list, name="list"),
    path("<int:pk>/", views.note_detail, name="detail"),
]
EOF
cat > notes/views.py <<'EOF'
from django.contrib.auth.decorators import login_required
from django.http import HttpRequest, HttpResponse
from django.shortcuts import get_object_or_404, render

from notes.models import Note


@login_required
def note_list(request: HttpRequest) -> HttpResponse:
    notes = Note.objects.filter(owner=request.user).order_by("-updated_at")
    return render(request, "notes/note_list.html", {"notes": notes})


@login_required
def note_detail(request: HttpRequest, pk: int) -> HttpResponse:
    note = get_object_or_404(Note, pk=pk, owner=request.user)
    return render(request, "notes/note_detail.html", {"note": note})
EOF
