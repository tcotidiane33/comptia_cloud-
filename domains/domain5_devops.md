# ♾️ Domaine 5 : Fondations DevOps (10%)

Bien que représentant 10% de l'examen, ce domaine contient des concepts techniques essentiels sur l'automatisation, le développement collaboratif et les architectures cloud modernes.

---

## 1. Gestion des Versions & Source Control (Git)

Git est l'outil standard pour suivre l'évolution du code source des applications et de l'IaC.

*   **Repository (Dépôt) :** Espace de stockage du projet et de son historique.
*   **Commit :** Instantané des modifications de fichiers validé dans l'historique du projet.
*   **Branching (Branches) :** Permet de travailler sur des fonctionnalités en isolation de la ligne principale (`main` ou `master`).
*   **Pull Request / Merge Request :** Processus de révision de code avant la fusion d'une branche de travail vers la branche principale.

---

## 2. Le Pipeline CI/CD

Le pipeline automatique gère la transition sécurisée du code de l'ordinateur du développeur jusqu'à la production.

```
[ Code ] ──> [ Build ] ──> [ Test ] ──> [ Release ] ──> [ Deploy ]
  └─────── CI (Intégration) ───────┘     └───── CD (Déploiement) ─────┘
```

*   **CI (Continuous Integration - Intégration Continue) :**
    *   *Principe :* Les développeurs fusionnent fréquemment leur code dans la branche principale.
    *   *Action :* Chaque commit déclenche automatiquement la compilation (build) et des tests unitaires/d'intégration automatisés pour détecter les régressions au plus tôt.
*   **CD (Continuous Delivery - Livraison Continue) :**
    *   *Principe :* L'application est buildée, testée et prête à être déployée en production à tout moment. Le déploiement effectif nécessite une **validation manuelle**.
*   **CD (Continuous Deployment - Déploiement Continu) :**
    *   *Principe :* Chaque modification validée par les tests automatiques est **déployée immédiatement** en production sans intervention humaine.

---

## 3. Outils DevOps Clés

L'examen demande de comprendre le rôle de ces technologies populaires :

*   **Ansible / Chef / Puppet :** Outils de gestion de configuration. Permettent de configurer automatiquement le système d'exploitation d'une VM (installer des packages, modifier des fichiers de configuration, gérer les services).
*   **Jenkins / GitHub Actions / GitLab CI :** Moteurs d'exécution de pipelines CI/CD pour orchestrer les tâches de build, de test et de déploiement.
*   **Kubernetes (K8s) :** Orchestrateur de conteneurs. Gère le déploiement, le dimensionnement (scaling), la résilience et le réseau d'applications conteneurisées.

---

## 4. Architectures Cloud Modernes

*   **Conteneurisation (Docker) :** Emballage d'une application et de toutes ses dépendances dans une image isolée s'exécutant sur un moteur de conteneur, garantissant un comportement identique quel que soit l'environnement.
*   **Serverless / FaaS (Function-as-a-Service) :** Modèle d'exécution cloud où le fournisseur gère entièrement les serveurs physiques. Le client écrit uniquement le code de la fonction (ex: AWS Lambda) qui s'exécute en réponse à des événements. Facturation à la milliseconde d'exécution.
*   **Architecture orientée événements (Event-Driven) :** Conception logicielle où les applications communiquent via des notifications d'événements (ex: envoi d'un message dans une file d'attente comme RabbitMQ ou Kafka lors d'une commande utilisateur).
