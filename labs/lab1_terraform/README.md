# 🛠️ Laboratoire 1 : Infrastructure as Code avec Terraform

Ce laboratoire pratique vous permet d'assimiler les concepts du **Domaine 2 (Déploiement)** concernant le provisionnement automatisé d'infrastructures.

---

## 🎯 Objectifs pédagogiques
1.  Comprendre la structure d'un code IaC déclaratif.
2.  Identifier les ressources fondamentales d'un réseau cloud (VPC, sous-réseaux, tables de routage, passerelle Internet).
3.  Pratiquer le cycle de vie classique de déploiement IaC.

---

## 💻 Instructions de déploiement (Local)

Pour tester ce code chez vous :

### Étape 1 : Prérequis
*   Installez [Terraform](https://developer.hashicorp.com/terraform/downloads).
*   Installez l'outil CLI de votre fournisseur cloud (ex: AWS CLI) et configurez vos accès avec `aws configure`.

### Étape 2 : Initialisation
Initialisez le projet pour télécharger le fournisseur (provider) AWS spécifié dans le code :
```bash
terraform init
```

### Étape 3 : Planification
Générez un plan d'exécution pour visualiser les ressources qui vont être créées sans les appliquer réellement (très utile pour l'examen) :
```bash
terraform plan
```

### Étape 4 : Application
Appliquez les changements pour créer l'infrastructure réseau sur votre compte AWS :
```bash
terraform apply
```
*(Saisissez `yes` pour confirmer l'action)*

### Étape 5 : Nettoyage (Crucial pour éviter les frais !)
Une fois l'exercice terminé, détruisez toutes les ressources provisionnées :
```bash
terraform destroy
```

---

## 📝 Questions clés pour l'examen (À retenir)
*   **Pourquoi utiliser `terraform plan` ?** Pour valider les changements d'infrastructure et éviter les erreurs de configuration avant le déploiement réel.
*   **Quelle est la différence entre sous-réseau public et privé ?** Le sous-réseau public a une route dans sa table de routage pointant vers l'Internet Gateway (`0.0.0.0/0 -> igw-xxxx`). Le sous-réseau privé n'a pas cette route.
*   **Qu'est-ce que le fichier `terraform.tfstate` ?** C'est le fichier d'état local qui enregistre la correspondance entre vos fichiers de configuration et les ressources réelles créées sur le cloud. Il ne doit jamais être modifié manuellement.
