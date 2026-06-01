# 🤖 Laboratoire 4 : Gestion de Configuration avec Ansible

Ce laboratoire pratique vous permet d'assimiler les concepts du **Domaine 5 (DevOps)** et du **Domaine 6 (Troubleshooting)** concernant l'automatisation de la configuration système.

---

## 🎯 Objectifs pédagogiques
1.  Comprendre l'architecture sans agent (agentless) d'Ansible.
2.  Identifier la structure d'un Playbook Ansible (YAML, hôtes, variables, tâches, handlers).
3.  Pratiquer le test de syntaxe et l'exécution de playbooks.

---

## 💻 Instructions d'exécution

### Étape 1 : Prérequis (Installation d'Ansible)
Sur macOS, vous pouvez installer Ansible facilement avec Homebrew :
```bash
brew install ansible
```

### Étape 2 : Vérification syntaxique (Syntax Check)
Avant de lancer un playbook en production, il est recommandé de valider son écriture YAML :
```bash
ansible-playbook -i hosts playbook.yml --syntax-check
```

### Étape 3 : Simulation d'exécution (Dry-Run / Check mode)
Le mode `--check` simule les modifications sans les appliquer réellement (très utile pour valider un déploiement sans impact) :
```bash
ansible-playbook -i hosts playbook.yml --check
```

### Étape 4 : Exécution réelle (Application)
Pour exécuter le playbook en local (le fichier d'inventaire `hosts` cible `localhost`) :
```bash
ansible-playbook -i hosts playbook.yml --ask-become-pass
```
*(Remarque: `--ask-become-pass` vous demandera le mot de passe administrateur `sudo` de votre Mac pour installer et configurer Nginx localement si l'OS est compatible)*

---

## 📝 Questions clés pour l'examen (À retenir)
*   **Quelle est la différence d'architecture entre Ansible et Puppet/Chef ?**
    *   **Ansible :** Fonctionne de manière **sans agent (agentless)** via SSH (ou WinRM sous Windows). Aucun logiciel client n'a besoin d'être installé sur les serveurs cibles.
    *   **Puppet / Chef :** Nécessitent l'installation d'un agent logiciel client sur chaque machine gérée pour communiquer avec le serveur maître.
*   **Qu'est-ce que l'idempotence ?** C'est la capacité d'un outil à appliquer la même configuration plusieurs fois de suite tout en garantissant que l'état final reste identique, sans répéter inutilement les actions déjà accomplies. Par exemple, si Nginx est déjà installé, Ansible n'essaiera pas de le réinstaller.
*   **À quoi sert un Handler dans Ansible ?** C'est une tâche spécifique qui ne s'exécute **que lorsqu'elle est notifiée** par une autre tâche ayant subi une modification (comme redémarrer un serveur web après avoir modifié son fichier de configuration).
