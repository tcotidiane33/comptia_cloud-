# 🏢 Domaine 1 : Architecture Cloud (23%)

Le premier domaine de la certification CompTIA Cloud+ valide votre compréhension de la conception et de la structure globale d'une infrastructure cloud.

---

## 1. Modèles de Cloud (Cloud Models)

Il existe quatre principaux modèles de déploiement cloud :

*   **Cloud Public :** Fourni par des tiers (AWS, Azure, GCP). Ressources partagées (multi-locataires / *multi-tenant*), hautement évolutives, modèle de paiement à l'usage (OpEx).
*   **Cloud Privé :** Dédié à une seule organisation. Hébergé sur site (on-premise) ou chez un hébergeur tiers. Sécurité et contrôle maximaux, mais coûts d'investissement initiaux élevés (CapEx).
*   **Cloud Hybride :** Combine du cloud privé (on-premise) et du cloud public, reliés par une technologie propriétaire ou standardisée (VPN, Direct Connect). Permet le *cloud bursting* (débordement vers le public lors des pics de charge).
*   **Multi-Cloud :** Utilisation de plusieurs fournisseurs de cloud public différents (ex: AWS pour le calcul, Azure pour l'Active Directory, GCP pour l'IA) pour éviter la dépendance à un seul fournisseur (*vendor lock-in*) et accroître la résilience.

---

## 2. Virtualisation & Hyperviseurs

La virtualisation est la technologie de base du cloud computing. Elle permet de découper les ressources matérielles physiques en plusieurs machines virtuelles (VM).

| Type d'Hyperviseur | Description | Exemple | Cas d'usage typique |
| :--- | :--- | :--- | :--- |
| **Type 1 (Bare-Metal)** | S'exécute directement sur le matériel physique (sans OS hôte). | VMware ESXi, Microsoft Hyper-V, KVM | Centres de données de production, fournisseurs cloud. |
| **Type 2 (Hosted)** | S'exécute par-dessus un système d'exploitation existant. | Oracle VirtualBox, VMware Workstation | Environnements de développement local, tests. |

---

## 3. Stockage Cloud (Storage)

Le choix du stockage dépend de la performance (IOPS), du coût et du type de données.

*   **Stockage Bloc (Block Storage) :**
    *   *Principe :* Les données sont divisées en blocs de taille fixe. Présenté comme un disque brut.
    *   *Cas d'usage :* Bases de données relationnelles, systèmes d'exploitation (VM).
    *   *Exemples :* AWS EBS, Azure Managed Disks.
*   **Stockage Fichier (File Storage) :**
    *   *Principe :* Stockage partagé accessible via des protocoles réseau standards (NFS pour Linux, SMB/CIFS pour Windows).
    *   *Cas d'usage :* Répertoires personnels partagés, serveurs de fichiers d'entreprise.
    *   *Exemples :* AWS EFS, Azure Files.
*   **Stockage Objet (Object Storage) :**
    *   *Principe :* Les données sont stockées sous forme d'objets contenant les données, des métadonnées personnalisées et un identifiant unique. Accessible via des API HTTP (REST).
    *   *Cas d'usage :* Sauvegardes, archivage, distribution de médias statiques (images, vidéos).
    *   *Exemples :* AWS S3, Azure Blob Storage.

---

## 4. Réseaux Cloud

La conception réseau assure la connectivité et la sécurité logique des charges de travail.

*   **VPC / VNet :** Un réseau virtuel isolé et dédié à votre compte au sein d'un cloud public.
*   **Sous-réseaux (Subnets) :**
    *   *Public :* Dispose d'une route directe vers une passerelle Internet (Internet Gateway). Héberge les répartiteurs de charge (Load Balancers) ou serveurs web publics.
    *   *Privé :* Pas de route directe vers Internet. Héberge les bases de données et serveurs d'applications sensibles. Utilise une passerelle NAT pour permettre aux ressources privées de sortir sur Internet pour les mises à jour sans être exposées.
*   **VPN IPsec vs Connexion Dédiée :**
    *   *VPN IPsec :* Connexion sécurisée sur l'Internet public. Rapide à configurer, économique, mais latence variable.
    *   *Connexion Dédiée (ex: AWS Direct Connect, Azure ExpressRoute) :* Liaison physique directe dédiée reliant le datacenter privé au cloud. Débits constants, latence minimale, sécurité maximale, mais coût élevé et long à déployer.
*   **CDN (Content Delivery Network) :** Réseau de serveurs de cache situés au plus près des utilisateurs finaux pour accélérer le chargement des contenus statiques et soulager le serveur d'origine.

---

## 5. Bases de Données Cloud

*   **Relationnelles (SQL) :** Structure de données stricte sous forme de tables. Idéal pour les transactions complexes (ACID). Ex: MySQL, PostgreSQL, Oracle, AWS RDS.
*   **Non Relationnelles (NoSQL) :** Flexibilité de schéma (Clé-valeur, Documents, Graphes, Colonnes). Évolutivité horizontale facile. Ex: MongoDB, Cassandra, DynamoDB.
