# Incident de démarrage

## Problème
Le conteneur Flaskr redémarre en boucle.
Nginx ne démarre pas car Flaskr est indisponible.

## Diagnostic
Commandes utilisées :
- docker compose ps -a
- docker compose logs app

Erreur constatée :
OSError: [Errno 30] Read-only file system: '/usr/local/var'

## Cause
Flask utilise un dossier situé en dehors du volume
autorisé en écriture.

## Correction
Configuration explicite du dossier instance de Flask
vers /app/instance, où le volume Docker est monté.

La protection read_only est conservée.
