# 🔍 Domaine 6 : Résolution de Pannes / Troubleshooting (12%)

Ce domaine teste vos compétences pratiques pour identifier, diagnostiquer et corriger les pannes au sein d'une infrastructure cloud.

---

## 1. Méthodologie CompTIA de Résolution de Problèmes (7 étapes)

Pour réussir les questions théoriques de troubleshooting, vous devez suivre rigoureusement l'approche systématique de CompTIA :

1.  **Identifier le problème :** Poser des questions au client, examiner les logs, déterminer s'il y a eu des changements récents.
2.  **Établir une théorie sur les causes probables :** Lister les causes possibles (commencer par les plus simples).
3.  **Tester la théorie pour en déterminer la cause réelle :** Si la théorie est confirmée, planifier l'action. Si elle est infirmée, formuler une nouvelle théorie.
4.  **Établir un plan d'action pour résoudre le problème et implémenter la solution :** S'assurer qu'il n'y a pas d'effets secondaires indésirables.
5.  **Vérifier la fonctionnalité complète du système :** Mettre en œuvre des mesures préventives si possible.
6.  **Documenter les résultats, les actions et les résultats :** Mettre à jour la base de connaissances interne.

---

## 2. Pannes Réseau & Commandes de Diagnostic CLI

Vous devez maîtriser l'utilisation et la fonction de ces utilitaires en ligne de commande :

*   **`ping` :** Teste la connectivité IP de base entre deux hôtes à l'aide de requêtes/réponses ICMP Echo.
*   **`traceroute` (Linux) / `tracert` (Windows) :** Affiche le chemin détaillé (route) emprunté par les paquets pour atteindre une destination en affichant chaque routeur intermédiaire. Utile pour identifier à quel niveau le paquet est bloqué.
*   **`nslookup` / `dig` :** Interroge les serveurs DNS pour résoudre des noms de domaine en adresses IP (ou inversement). `dig` est plus complet et affiche plus de détails techniques de résolution.
*   **`netstat` / `ss` :** Affiche les connexions réseau actives, les tables de routage, et les ports sur lesquels le système écoute.
*   **`ipconfig` (Windows) / `ifconfig` ou `ip addr` (Linux) :** Affiche la configuration réseau actuelle de la machine (Adresse IP, masque de sous-réseau, passerelle par défaut).

---

## 3. Problèmes Communs & Résolutions

### A. Problèmes de DNS (Domain Name System)
*   *Symptôme :* Impossible de se connecter en utilisant le nom de domaine `ex.com`, mais la connexion fonctionne en direct avec l'adresse IP.
*   *Diagnostic :* Utiliser `nslookup ex.com`. Si la résolution échoue, le serveur DNS local est mal configuré ou injoignable.

### B. Problèmes de Permissions IAM
*   *Symptôme :* Une application ou un utilisateur reçoit une erreur `Access Denied` ou `Forbidden` lors d'une requête sur un service cloud.
*   *Diagnostic :* Vérifier les politiques d'accès IAM associées à l'identité. S'assurer que les rôles requis n'ont pas expiré et que le principe du moindre privilège a été configuré sans bloquer les requêtes valides.

### C. Erreur de Ressources Saturées (Sizing)
*   *Symptôme :* Latence applicative élevée, requêtes HTTP 503 (Service Unavailable) ou processus tués subitement (Out Of Memory - OOM).
*   *Diagnostic :* Vérifier les métriques d'utilisation CPU/RAM de l'instance. Augmenter la taille de l'instance (*Scale Up*) ou ajouter des instances derrière le répartiteur de charge (*Scale Out*).
