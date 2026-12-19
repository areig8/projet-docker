# Rapport de sécurité

## Outil utilisé

Trivy, exécuté dans un conteneur Docker.
Les images sont exportées avant analyse afin de ne pas
monter le socket Docker dans le conteneur de scan.

## Résultats

| Image | HIGH | CRITICAL | Total |
|---|---:|---:|---:|
| flaskr:1.0 | 54 | 0 | 54 |
| flaskr-proxy:1.0 | 96 | 9 | 105 |
| Total | 150 | 9 | 159 |

Le scan est limité aux vulnérabilités HIGH et CRITICAL.

Les résultats détaillés sont disponibles dans :
- scan-flaskr.txt
- scan-nginx.txt

## Mesures de sécurité appliquées

- Exécution des deux services sans utilisateur root.
- Suppression des capacités Linux.
- Interdiction de l'élévation des privilèges.
- Système de fichiers Flaskr en lecture seule.
- Réseau backend interne.
- Exposition du proxy uniquement sur localhost.
- Limitation des ressources CPU et mémoire.
- Secret applicatif exclu du dépôt Git.

## Risques résiduels

Des vulnérabilités restent présentes dans les images,
notamment dans Nginx et ses bibliothèques système.

Les restrictions appliquées réduisent la surface
d'attaque mais ne corrigent pas les vulnérabilités.

## Mesures correctives envisagées

- Mettre à jour les images de base.
- Mettre à jour les dépendances.
- Traiter en priorité les vulnérabilités critiques.
- Relancer Trivy après chaque reconstruction.
- Vérifier le fonctionnement après chaque mise à jour.

L'exploitabilité individuelle des vulnérabilités
n'a pas été vérifiée.
