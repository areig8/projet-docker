# Mise à jour et rollback

## Versionnement

Les images applicatives utilisent des tags de version.

- flaskr:1.0 : version initiale
- flaskr:1.1 : version modifiée

La variable APP_VERSION permet de sélectionner
la version à déployer.

## Mise à jour

Une modification de la route /hello a été réalisée.

Commandes utilisées :

    APP_VERSION=1.1 docker compose build app
    APP_VERSION=1.1 docker compose up -d --no-build --force-recreate

Résultat obtenu : Hello, World! Version 1.1

Le serveur a répondu avec un code HTTP 200.

## Rollback

    APP_VERSION=1.0 docker compose up -d --no-build --force-recreate

Résultat obtenu : Hello, World!

Le retour à la version précédente fonctionne
sans reconstruction de l'image.

## Stockage

Le volume Docker est indépendant des conteneurs.
Il n'est pas supprimé pendant ces opérations.

## Maintenance

Les images de base et les dépendances doivent être
régulièrement mises à jour et analysées avec Trivy.

## Résultats des tests

- Construction de la version 1.1 : OK
- Déploiement : OK
- Healthcheck : OK
- Rollback : OK
