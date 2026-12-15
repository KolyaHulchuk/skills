#!/usr/bin/env bash
set -euo pipefail
mkdir -p movies/migrations
touch movies/__init__.py movies/migrations/__init__.py
cat > movies/models.py <<'EOF'
from django.db import models


class Movie(models.Model):
    title = models.CharField(max_length=200)
    year = models.PositiveSmallIntegerField()
    view_count = models.PositiveBigIntegerField(default=0)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)
EOF
