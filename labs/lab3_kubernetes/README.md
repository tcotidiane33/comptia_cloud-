# ☸️ Laboratoire 3 : Orchestration de Conteneurs avec Kubernetes

Ce laboratoire pratique vous permet d'assimiler les concepts du **Domaine 1 (Architecture)** et du **Domaine 5 (DevOps)** concernant l'orchestration et la scalabilité horizontale.

---

## 🎯 Objectifs pédagogiques
1.  Comprendre la structure d'un manifeste YAML Kubernetes.
2.  Identifier le rôle d'un contrôleur `Deployment` (gestion des Pods) et d'un `Service` (routage réseau).
3.  Pratiquer les commandes de base de `kubectl`.

---

## 💻 Instructions d'exécution (Simulé ou Local)

### Étape 1 : Prérequis
*   Avoir un cluster Kubernetes local actif (comme **Minikube**, **Kind**, ou en activant Kubernetes dans **Docker Desktop**).
*   Installer l'outil en ligne de commande [kubectl](https://kubernetes.io/docs/tasks/tools/).

### Étape 2 : Déploiement des ressources
Appliquez le fichier manifeste YAML pour créer le déploiement et le service dans votre cluster :
```bash
kubectl apply -f deployment.yaml
```

### Étape 3 : Vérification du statut des ressources
Vérifiez que les 3 répliques de Pods sont en cours d'exécution :
```bash
kubectl get pods
```
Vérifiez le service associé :
```bash
kubectl get service comptia-web-service
```

### Étape 4 : Test d'accès
Si vous utilisez Docker Desktop ou Minikube, vous pouvez accéder au serveur web via l'adresse suivante :
👉 `http://localhost:30080` (Le port externe défini par `nodePort`).

### Étape 5 : Nettoyage
Supprimez les ressources pour nettoyer votre environnement de test :
```bash
kubectl delete -f deployment.yaml
```

---

## 📝 Questions clés pour l'examen (À retenir)
*   **Qu'est-ce qu'un Pod ?** C'est la plus petite unité d'exécution déployable dans Kubernetes, contenant un ou plusieurs conteneurs partageant le même réseau et stockage.
*   **Quel est le rôle du champ `replicas` ?** Il définit le nombre cible de Pods en cours d'exécution simultanée. Si un pod tombe en panne, le contrôleur de déploiement en crée automatiquement un nouveau pour maintenir ce nombre.
*   **À quoi sert un `Service` dans Kubernetes ?** Les adresses IP des Pods étant temporaires et changeantes (éphémères), le Service fournit une adresse IP stable et un point d'accès réseau unique pour distribuer (load balancer) le trafic vers les Pods correspondants.
