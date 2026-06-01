# ⚙️ Domaine 3 : Opérations Cloud (17%)

Le troisième domaine aborde la gestion continue de l'environnement de production, la maintenance, la sauvegarde et l'analyse de performance.

---

## 1. Gestion du Cycle de Vie des Ressources

*   **Gestion des Correctifs (Patch Management) :**
    *   Application régulière de mises à jour de sécurité et de corrections de bugs sur les systèmes d'exploitation et applications.
    *   *Fenêtre de maintenance :* Période planifiée d'activité réduite ou d'arrêt pour appliquer les mises à jour majeures.
    *   *Stratégie de rollback :* Plan de secours pour restaurer l'état précédent en cas d'échec du correctif.
*   **Mise à jour et Déclassement (Deprecation) :**
    *   Suivi des cycles de vie des images d'OS et des services cloud (Fin de vie / *End of Life* - EOL).
    *   Nettoyage des ressources orphelines (ex: volumes de stockage non rattachés, adresses IP publiques inutilisées) pour optimiser les coûts.

---

## 2. Sauvegarde & Plan de Reprise d'Activité (DRP)

La gestion des sauvegardes garantit la résilience des données face aux pannes ou aux cyberattaques (telles que les ransomwares).

### A. Paramètres Critiques (RTO et RPO)

*   **RPO (Recovery Point Objective - Perte de Données Maximale Tolérable) :**
    La quantité maximale de données qu'une entreprise peut se permettre de perdre (mesurée en temps). Ex: si le RPO est de 4 heures, vous devez faire des sauvegardes au moins toutes les 4 heures.
*   **RTO (Recovery Time Objective - Temps de Restauration Maximal Tolérable) :**
    Le temps nécessaire pour rétablir les services système après une panne majeure.

```
Instant de la panne
       │
◄──────┼──────►
  RPO     RTO
(Passé)  (Futur)
```

### B. Types de Sauvegardes

1.  **Sauvegarde Complète (Full) :** Sauvegarde de la totalité des données. Longue et consommatrice d'espace, mais restauration rapide en une seule étape.
2.  **Sauvegarde Incrémentale :** Sauvegarde uniquement les données modifiées depuis la *dernière sauvegarde (complète ou incrémentale)*. Rapide à réaliser, mais restauration lente car il faut appliquer la sauvegarde complète puis chaque incrément dans l'ordre.
3.  **Sauvegarde Différentielle :** Sauvegarde uniquement les données modifiées depuis la *dernière sauvegarde complète*. Plus volumineuse que l'incrémentale, mais restauration plus rapide (nécessite uniquement la sauvegarde complète + la dernière différentielle).

---

## 3. Observabilité & Supervision

L'observabilité combine trois piliers fondamentaux pour comprendre l'état de santé du cloud :

*   **Les Métriques (Metrics) :** Données numériques mesurées au fil du temps (ex: utilisation CPU %, bande passante réseau, mémoire disponible). Utilisées pour déclencher des alarmes d'auto-scaling.
*   **Les Journaux (Logs) :** Enregistrements textuels détaillant les événements (ex: logs d'accès web, erreurs système, logs d'audit de sécurité).
*   **Les Traces :** Suivi du cheminement d'une requête à travers les différents microservices d'une application distribuée.

---

## 4. Outils de Notification et Alerting
*   **Seuils d'alerte (Thresholds) :** Configuration de valeurs limites déclenchant des notifications (ex: Alerte si CPU > 85% pendant plus de 5 minutes).
*   **SMTP / SNMP / Webhooks :** Protocoles de transmission des alertes vers les équipes d'astreinte ou les outils de gestion d'incidents (PagerDuty, Slack, Teams).
