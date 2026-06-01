# 🚀 Domaine 2 : Déploiement Cloud (19%)

Le deuxième domaine se concentre sur les stratégies de migration des charges de travail existantes et le provisionnement automatisé des ressources cloud.

---

## 1. Stratégies de Migration (Les 6 R)

Lors du passage d'un environnement sur site (*on-premise*) vers le cloud, les entreprises adoptent l'une de ces approches :

*   **Rehosting (Lift & Shift) :**
    *   *Principe :* Déplacer l'application telle quelle sans modification (ex: copier l'image d'une VM on-premise vers le cloud).
    *   *Avantage :* Rapide, faible risque initial.
    *   *Inconvénient :* N'exploite pas les avantages natifs du cloud (auto-scaling, managé).
*   **Replatforming (Lift, Tinker & Shift) :**
    *   *Principe :* Faire de légères optimisations sans modifier l'architecture centrale.
    *   *Exemple :* Transférer une base de données MySQL autogérée sur VM vers un service managé comme AWS RDS.
*   **Refactoring / Re-architecting :**
    *   *Principe :* Réécrire l'application pour utiliser des fonctionnalités natives cloud (microservices, serverless, conteneurs).
    *   *Avantage :* Rentabilité et performance optimales.
    *   *Inconvénient :* Coûteux et long en développement.
*   **Relocating (Hypervisor-Level Migration) :**
    *   *Principe :* Déplacer des machines virtuelles (par ex. VMware) vers un environnement cloud compatible sans interruption de service (ex: VMware on AWS).
*   **Repurchasing (Drop & Replace) :**
    *   *Principe :* Remplacer l'application existante par une solution SaaS (Software-as-a-Service). Ex: passer de Microsoft Exchange interne à Microsoft 365.
*   **Retaining & Retiring :**
    *   *Retain :* Conserver certaines applications sensibles ou anciennes sur site.
    *   *Retire :* Supprimer les applications inutiles pour simplifier l'infrastructure.

---

## 2. Infrastructure as Code (IaC)

L'IaC permet de définir, provisionner et gérer l'infrastructure à l'aide de fichiers de configuration textuels.

*   **Avantages de l'IaC :**
    *   *Répétabilité & Cohérence :* Élimine les erreurs humaines liées aux configurations manuelles.
    *   *Versionnage :* Permet de suivre et auditer les modifications de l'infrastructure via Git.
    *   *Vitesse :* Déploiement instantané d'environnements complets (Dev, Test, Prod).
*   **Méthodes d'IaC :**
    *   *Déclarative (Recommandée) :* On définit l'état final souhaité (ex: Terraform, AWS CloudFormation). L'outil calcule les étapes pour y parvenir.
    *   *Impérative :* On écrit des scripts spécifiant chaque étape et commande (ex: scripts Bash, AWS CLI).

---

## 3. Provisionnement & Dimensionnement des Ressources

*   **Auto-Scaling (Mise à l'échelle automatique) :**
    *   *Horizontale (Scaling Out/In) :* Ajouter ou supprimer des instances de serveurs. Idéal pour la haute disponibilité.
    *   *Verticale (Scaling Up/Down) :* Augmenter ou réduire les ressources (CPU, RAM) d'une instance existante. Nécessite souvent un redémarrage (temps d'arrêt).
*   **Haute Disponibilité (High Availability - HA) :**
    *   *Zones de Disponibilité (AZ) :* Centres de données distincts et isolés au sein d'une même région cloud. Les applications HA doivent être réparties sur plusieurs AZ.
    *   *Régions :* Zones géographiques indépendantes. Utilisé pour la reprise après sinistre (Disaster Recovery).
