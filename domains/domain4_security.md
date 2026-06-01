# 🔒 Domaine 4 : Sécurité Cloud & Conformité (19%)

Le quatrième domaine évalue vos connaissances sur la protection des données, des identités et des infrastructures dans le cloud, ainsi que le respect des réglementations.

---

## 1. Gestion des Identités et des Accès (IAM)

La sécurité dans le cloud repose principalement sur l'IAM (Identity and Access Management) pour valider *qui* accède à *quoi*.

*   **Le Principe du Moindre Privilège (Least Privilege) :** Accorder aux utilisateurs et systèmes uniquement les droits strictement nécessaires pour accomplir leur tâche, et rien de plus.
*   **Authentification Multifacteur (MFA) :** Ajoute une couche de sécurité en demandant au moins deux facteurs d'authentification (ce que je sais (mot de passe), ce que je possède (téléphone/token), ce que je suis (biométrie)).
*   **SSO (Single Sign-On / Authentification Unique) :** Permet à un utilisateur de s'authentifier une seule fois et d'accéder à plusieurs applications sans réintroduire ses identifiants. Utilise souvent des protocoles comme SAML 2.0 ou OIDC.
*   **RBAC (Role-Based Access Control) :** Attribution de permissions à des rôles (ex: Admin, Lecteur, Développeur) plutôt qu'à des individus directement, ce qui simplifie grandement la gestion des accès.

---

## 2. Contrôles de Sécurité Réseau

*   **Groupes de Sécurité (Security Groups) :**
    *   Fonctionnent au niveau de l'**instance** (pare-feu dynamique / *stateful*).
    *   Si vous autorisez le trafic entrant (ex: port 80), le trafic sortant associé est automatiquement autorisé sans règle spécifique.
*   **NACL (Network Access Control Lists) :**
    *   Fonctionnent au niveau du **sous-réseau** (pare-feu statique / *stateless*).
    *   Les règles doivent être écrites explicitement pour le trafic entrant ET sortant.
*   **WAF (Web Application Firewall) :** Protège les applications web contre les attaques courantes de la couche applicative (couche 7) comme les injections SQL ou le Cross-Site Scripting (XSS).
*   **CASB (Cloud Access Security Broker) :** Logiciel ou service situé entre les utilisateurs et les applications cloud pour appliquer les politiques de sécurité (chiffrement, DLP, contrôle des accès SaaS non autorisés).

---

## 3. Chiffrement & Protection des Données

*   **Chiffrement symétrique vs asymétrique :**
    *   *Symétrique :* Même clé pour chiffrer et déchiffrer (rapide, idéal pour les gros volumes de données au repos). Ex: AES.
    *   *Asymétrique :* Clé publique pour chiffrer, clé privée pour déchiffrer (idéal pour l'échange de clés et les connexions réseau). Ex: RSA, ECC.
*   **HSM (Hardware Security Module) :** Périphérique matériel dédié et hautement sécurisé pour générer, stocker et gérer les clés de chiffrement de manière isolée.
*   **Chiffrement des données :**
    *   *Au repos (At rest) :* Données stockées sur disque (ex: BitLocker, DM-Crypt, chiffrement natif S3).
    *   *En transit (In transit) :* Données circulant sur le réseau (ex: HTTPS/TLS, VPN IPsec/SSL).

---

## 4. Normes de Conformité Règlementaire

L'examen demande d'identifier les principaux référentiels de conformité :

*   **PCI DSS (Payment Card Industry Data Security Standard) :** Réglementation obligatoire pour toute organisation qui traite, stocke ou transmet des données de cartes de crédit.
*   **GDPR / RGPD (General Data Protection Regulation) :** Réglementation européenne sur la protection des données personnelles et de la vie privée.
*   **HIPAA :** Loi américaine régissant la protection et la confidentialité des données de santé.
*   **SOC 2 (System and Organization Controls 2) :** Rapport d'audit évaluant les contrôles d'une entreprise de services liés à la sécurité, à la disponibilité, à l'intégrité du traitement, à la confidentialité et au respect de la vie privée.
