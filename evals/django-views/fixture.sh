#!/usr/bin/env bash
set -euo pipefail
mkdir -p notes/migrations notes/templates/notes
touch notes/__init__.py notes/migrations/__init__.py
cat > notes/models.py <<'EOF'
from django.conf import settings
from django.db import models


class Category(models.Model):
    name = models.CharField(max_length=80)


class Tag(models.Model):
    name = models.CharField(max_length=40)


class Note(models.Model):
    owner = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.CASCADE, related_name="notes")
    category = models.ForeignKey(Category, on_delete=models.PROTECT, related_name="notes")
    tags = models.ManyToManyField(Tag, related_name="notes", blank=True)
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
cat > notes/templates/notes/note_list.html <<'EOF'
{% for note in notes %}
  <article>
    <h2><a href="{% url 'notes:detail' note.pk %}">{{ note.title }}</a></h2>
    <p>{{ note.category.name }}</p>
    <ul>{% for tag in note.tags.all %}<li>{{ tag.name }}</li>{% endfor %}</ul>
  </article>
{% endfor %}
EOF
cat > notes/templates/notes/note_detail.html <<'EOF'
<h1>{{ note.title }}</h1>
<p>{{ note.category.name }}</p>
<ul>{% for tag in note.tags.all %}<li>{{ tag.name }}</li>{% endfor %}</ul>
<div>{{ note.body|linebreaks }}</div>
EOF
