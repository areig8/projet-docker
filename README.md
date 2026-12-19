# Projet Docker

Pour ce projet, j'ai choisi Flaskr, une application de blog existante en Python.

J'ai utilisé Docker pour faire tourner Flaskr avec Nginx en reverse proxy. La base de données utilisée est SQLite.

## Lancer le projet

```bash
cp .env.example .env
docker compose up -d --build
```

Le blog est accessible sur http://localhost:8080

## Ce que j'ai fait

- Dockerfile avec un build multi-stage
- Configuration des deux services avec Docker Compose
- Utilisateurs non-root
- Volume pour conserver les articles
- Healthcheck de Flaskr
- Limitation de la RAM et du CPU
- Analyse des vulnérabilités avec Trivy

J'ai aussi testé la sauvegarde, la restauration et le retour à une ancienne version de l'application.

Il reste des vulnérabilités à corriger.

Les scripts sont dans le dossier `scripts` et la documentation dans `docs`.
