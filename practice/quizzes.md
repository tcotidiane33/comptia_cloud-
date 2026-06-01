# 📝 QCM d'Entraînement : CompTIA Cloud+ (CV0-004)

Testez vos connaissances avec ces questions types conformes aux exigences de l'examen de certification. Les explications détaillées se trouvent en fin de document.

---

## ❓ Questions

### Question 1 (Architecture)
Une entreprise souhaite déployer une base de données relationnelle hautement transactionnelle dans le cloud. Quel type de stockage offre les meilleures performances en termes d'IOPS et de latence pour cette base de données ?
*   A. Le stockage objet (Object Storage)
*   B. Le stockage fichier (File Storage)
*   C. Le stockage bloc (Block Storage)
*   D. Le stockage froid (Archive Storage)

### Question 2 (Déploiement)
Un ingénieur cloud doit déployer un nouvel environnement de test identique à l'environnement de production actuel. Quelle méthode permet de garantir que les configurations réseau et de serveurs soient parfaitement identiques et reproductibles sans intervention manuelle ?
*   A. L'utilisation de scripts d'installation impératifs écrits en Bash
*   B. L'implémentation de l'Infrastructure as Code (IaC) avec un outil déclaratif
*   C. La duplication manuelle des machines virtuelles via la console web du fournisseur
*   D. La rédaction d'une procédure d'installation PDF détaillée pour l'équipe système

### Question 3 (Opérations)
Dans le cadre de la définition d'un plan de reprise d'activité (DRP), la direction fixe une perte de données maximale tolérée de 2 heures en cas de sinistre. Quel paramètre a été défini ?
*   A. RTO (Recovery Time Objective)
*   B. SLA (Service Level Agreement)
*   C. RPO (Recovery Point Objective)
*   D. MTBF (Mean Time Between Failures)

### Question 4 (Sécurité)
Vous configurez les accès à un nouveau compartiment de stockage cloud contenant des rapports financiers. Quel principe fondamental de sécurité devez-vous appliquer lors de l'attribution des droits d'accès aux employés ?
*   A. L'authentification unique (SSO)
*   B. Le principe du moindre privilège (Least Privilege)
*   C. La défense en profondeur (Defense in Depth)
*   D. Le contrôle d'accès basé sur les attributs (ABAC)

### Question 5 (DevOps)
Quelle est la principale différence entre le Déploiement Continu (Continuous Deployment) et la Livraison Continue (Continuous Delivery) dans un pipeline CI/CD ?
*   A. La Livraison Continue automatise le déploiement en production, contrairement au Déploiement Continu.
*   B. Le Déploiement Continu nécessite une approbation manuelle pour le passage en production, tandis que la Livraison Continue automatise tout de bout en bout.
*   C. La Livraison Continue prépare le code pour la production mais nécessite un déclenchement ou une validation manuelle pour déployer, tandis que le Déploiement Continu déploie automatiquement chaque commit validé en production.
*   D. La Livraison Continue ne s'applique qu'aux applications conteneurisées.

### Question 6 (Troubleshooting)
Un serveur d'applications déployé dans un sous-réseau privé doit télécharger des mises à jour logicielles depuis un serveur miroir public sur Internet. Cependant, la connexion échoue. Quel composant réseau est probablement manquant ou mal configuré pour permettre cette sortie sécurisée ?
*   A. Une passerelle NAT (NAT Gateway)
*   B. Une passerelle Internet (Internet Gateway)
*   C. Un répartiteur de charge (Load Balancer)
*   D. Un serveur de cache CDN (Content Delivery Network)

### Question 7 (Sécurité)
Un administrateur réseau souhaite bloquer le trafic provenant d'une adresse IP suspecte spécifique sur l'ensemble d'un sous-réseau cloud. Quel composant doit être modifié en priorité ?
*   A. Le groupe de sécurité (Security Group)
*   B. La table de routage (Route Table)
*   C. La liste de contrôle d'accès réseau (NACL)
*   D. Le pare-feu local du système d'exploitation de la VM

### Question 8 (Architecture)
Une entreprise utilise un cloud privé pour héberger ses données sensibles, mais souhaite utiliser le cloud public uniquement pour absorber les pics de charge saisonniers. Quel modèle de cloud décrit cette configuration ?
*   A. Cloud Public Pur
*   B. Cloud Multi-tenant
*   C. Cloud Hybride
*   D. Cloud Communautaire

### Question 9 (Opérations)
Vous devez choisir une stratégie de sauvegarde pour un serveur de base de données. Vous devez minimiser le temps nécessaire pour restaurer l'intégralité du système après une panne, quitte à ce que les sauvegardes quotidiennes prennent plus de place. Quelle méthode est la plus adaptée ?
*   A. Sauvegarde complète hebdomadaire + sauvegardes incrémentales quotidiennes
*   B. Sauvegarde complète hebdomadaire + sauvegardes différentielles quotidiennes
*   C. Sauvegardes incrémentales quotidiennes uniquement
*   D. Sauvegardes instantanées (Snapshots) de sous-réseau

### Question 10 (Troubleshooting)
Un développeur vous signale qu'il ne parvient pas à joindre l'application web nouvellement déployée via l'adresse `http://mon-app.cloud`. Toutefois, vous parvenez à charger la page en utilisant directement l'adresse IP publique de la machine. Quel outil CLI devez-vous utiliser en premier pour diagnostiquer ce problème ?
*   A. `ping`
*   B. `traceroute`
*   C. `nslookup`
*   D. `netstat`

---

## 🔑 Corrigé et Explications

### Explication 1
*   **Bonne réponse : C (Le stockage bloc)**
*   *Raison :* Le stockage bloc (ex: AWS EBS) se connecte directement aux VM et offre une latence très faible avec des IOPS configurables et élevées, ce qui est indispensable pour les transactions fréquentes des bases de données. Le stockage objet (A) est trop lent et n'autorise pas la modification de parties de fichiers. Le stockage fichier (B) est destiné au partage réseau et est moins performant pour les bases de données SQL lourdes.

### Explication 2
*   **Bonne réponse : B (IaC déclaratif)**
*   *Raison :* L'IaC déclarative (ex: Terraform) définit l'état cible et garantit la répétabilité parfaite et automatique de l'infrastructure sans dérive de configuration. Les scripts impératifs (A) peuvent échouer à mi-chemin et laisser le système dans un état instable.

### Explication 3
*   **Bonne réponse : C (RPO - Recovery Point Objective)**
*   *Raison :* Le RPO définit la quantité de données maximale tolérée qu'une entreprise peut perdre (exprimée en temps). Perdre au maximum 2 heures de données signifie que les sauvegardes doivent être faites toutes les 2 heures au minimum. Le RTO (A) désigne le temps nécessaire pour rétablir le service après la panne.

### Explication 4
*   **Bonne réponse : B (Principe du moindre privilège)**
*   *Raison :* Le moindre privilège garantit qu'un utilisateur n'a accès qu'aux ressources nécessaires à son travail, réduisant la surface d'attaque en cas de compromission de compte. Le SSO (A) est une méthode d'authentification unique mais ne gère pas les restrictions de privilèges sur les fichiers financiers.

### Explication 5
*   **Bonne réponse : C**
*   *Raison :* La livraison continue (Delivery) s'arrête juste avant la mise en production, attendant une approbation humaine. Le déploiement continu (Deployment) automatise le passage en production dès que tous les tests du pipeline sont validés.

### Explication 6
*   **Bonne réponse : A (Passerelle NAT)**
*   *Raison :* Une passerelle NAT permet aux ressources situées dans un sous-réseau privé d'initier des connexions sortantes vers Internet (par exemple pour des mises à jour) tout en empêchant les connexions entrantes non sollicitées de l'extérieur. Une passerelle Internet (B) nécessiterait d'exposer la machine avec une IP publique.

### Explication 7
*   **Bonne réponse : C (NACL)**
*   *Raison :* Les NACL fonctionnent au niveau du sous-réseau et sont statiques (*stateless*), ce qui les rend idéales pour bloquer explicitement une adresse IP spécifique (règle de type *Deny*). Les Groupes de Sécurité (A) sont dynamiques (*stateful*) et, dans la plupart des clouds publics, n'autorisent que des règles d'autorisation (*Allow*) et ne permettent pas de définir des règles de refus (*Deny*) explicites.

### Explication 8
*   **Bonne réponse : C (Cloud Hybride)**
*   *Raison :* L'architecture hybride combine cloud privé et cloud public. Le mécanisme consistant à basculer temporairement la charge vers le cloud public lors des pics s'appelle le *cloud bursting*.

### Explication 9
*   **Bonne réponse : B**
*   *Raison :* La restauration d'une sauvegarde différentielle ne nécessite que deux fichiers : la dernière sauvegarde complète et la dernière sauvegarde différentielle. À l'inverse, restaurer avec des incrémentales (A) exige la sauvegarde complète et *toutes* les sauvegardes incrémentales intermédiaires, ce qui prend plus de temps et augmente le risque d'erreur en cas de fichier corrompu dans la chaîne.

### Explication 10
*   **Bonne réponse : C (nslookup)**
*   *Raison :* Puisque l'application répond via son IP publique mais pas via son nom de domaine, le problème vient très probablement de la résolution DNS. `nslookup` (ou `dig`) permet de vérifier si le nom de domaine résout correctement l'adresse IP.
