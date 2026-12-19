# Architecture Docker

```mermaid
flowchart TD
    U[Navigateur localhost:8080]
    subgraph Frontend
        N[Nginx :8080]
    end
    subgraph Backend interne
        N
        A[Flaskr / Gunicorn :8000]
    end
    V[(Volume data - SQLite)]
    U --> N
    N -->|HTTP - DNS Docker| A
    A --> V
```

Nginx appartient aux deux réseaux.
Flaskr appartient uniquement au réseau backend.

SQLite est intégré à Flaskr et ne nécessite pas
de serveur de base de données supplémentaire.

Seul le port 8080 du proxy est publié sur localhost.
