# HEH - Infrastructure AWS avec Terraform et GitHub Actions

## 1. Présentation du projet

**Auteur :** CHEDJOU WOKAM Ange  
**Projet :** Infrastructure as Code et automatisation DevOps  
**Plateforme :** AWS Academy Learner Lab  
**Dépôt GitHub :** https://github.com/maeva119/heh-terraform-aws

### Objectif

Ce projet consiste à concevoir, déployer et automatiser une
infrastructure AWS à l'aide de Terraform, GitHub et GitHub Actions.

L'infrastructure doit être réutilisable pour trois environnements :

- DEV
- STAGING
- PROD

Le projet est organisé en cinq fiches progressives.

## 2. Technologies utilisées

| Technologie | Utilisation |
|---|---|
| AWS | Infrastructure Cloud |
| Terraform 1.17.1 | Infrastructure as Code |
| AWS CLI 2.41.2 | Administration AWS |
| Git 2.56.1 | Versionnement |
| GitHub | Hébergement du code et Pull Requests |
| Amazon S3 | Stockage distant des états Terraform |
| Amazon VPC | Réseau virtuel |
| Amazon EC2 | Hébergement applicatif |
| Nginx | Serveur Web |
| Bash | Scripts d'automatisation |
| GitHub Actions | CI Terraform sur les Pull Requests |

Environnement de développement : Windows 11, PowerShell et Git Bash.

## 3. Organisation du dépôt

```text
heh-terraform-aws/
|
|-- .gitignore
|-- README.md
|-- journal_ia.md
|
|-- scripts/
|   |-- create_bucket.sh
|
|-- terraform/
|   |
|   |-- modules/
|   |   |-- application/
|   |       |-- main.tf
|   |       |-- variables.tf
|   |       |-- outputs.tf
|   |       |-- templates/
|   |           |-- user_data.sh.tpl
|   |
|   |-- environments/
|       |-- dev/
|           |-- network/
|           |   |-- backend.tf
|           |   |-- main.tf
|           |   |-- variables.tf
|           |   |-- outputs.tf
|           |   |-- terraform.tfvars
|           |
|           |-- application/
|               |-- backend.tf
|               |-- main.tf
|               |-- variables.tf
|               |-- outputs.tf
|               |-- terraform.tfvars
```

Les fichiers `.terraform.lock.hcl` générés par Terraform
doivent également être conservés dans Git.

Les environnements STAGING et PROD seront développés
dans les prochaines fiches.

## 4. Fiche 1 : Préparation

### 4.1 Installation des outils

Versions vérifiées :

- Terraform : 1.17.1
- AWS CLI : 2.41.2
- Git : 2.56.1

Commandes :

```bash
terraform version
aws --version
git --version
```

### 4.2 Configuration AWS

Région utilisée :

```text
us-east-1
```

Authentification réalisée avec les identifiants temporaires
AWS Academy Learner Lab.

Vérification :

```bash
aws sts get-caller-identity --profile default
```

Aucun identifiant AWS ne doit être enregistré dans Git.

### 4.3 Buckets S3

Trois buckets ont été créés pour les états Terraform.

| Environnement | Bucket |
|---|---|
| DEV | heh-ange-chedjou-tfstate-dev-2026 |
| STAGING | heh-ange-chedjou-tfstate-staging-2026 |
| PROD | heh-ange-chedjou-tfstate-prod-2026 |

Les noms initiaux étant indisponibles, ils ont été remplacés
par des noms plus spécifiques.

### 4.4 Sécurité des buckets

Les trois buckets ont été configurés avec :

- Versioning activé
- Chiffrement AES256
- Blocage complet des accès publics

Ces paramètres ont été vérifiés avec AWS CLI.

### 4.5 Script d'amorçage

Le script est disponible dans :

```text
scripts/create_bucket.sh
```

Exécution depuis Git Bash :

```bash
bash scripts/create_bucket.sh
```

Le script crée les buckets et configure leurs protections.

### 4.6 Sécurité Git

Le fichier `.gitignore` exclut notamment :

- Les états Terraform
- Les plans Terraform
- Les répertoires `.terraform`
- Les fichiers de variables sensibles
- Les identifiants AWS

## 5. Fiche 2 : Infrastructure Terraform DEV

### 5.1 Architecture

L'infrastructure est séparée en deux composants :

**Network**
- VPC
- Sous-réseaux publics
- Sous-réseaux privés
- Internet Gateway
- NAT Gateway
- Tables de routage

**Application**
- Security Group HTTP
- Instance EC2
- Installation automatique de Nginx
- Page Web personnalisée

Cette séparation permet de gérer indépendamment
les ressources réseau et applicatives.

### 5.2 Réseau DEV

| Paramètre | Valeur |
|---|---|
| Région | us-east-1 |
| VPC | 10.10.0.0/16 |
| Public 1 | 10.10.101.0/24 |
| Public 2 | 10.10.102.0/24 |
| Privé 1 | 10.10.1.0/24 |
| Privé 2 | 10.10.2.0/24 |
| Zones | us-east-1a, us-east-1b |
| NAT Gateway | 1 |

Le réseau a été déployé avec :

```hcl
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.9.0"
}
```

Les paramètres réseau sont transmis au module par variables.

Résultat du premier déploiement :

```text
Apply complete! Resources: 19 added, 0 changed, 0 destroyed.
```

### 5.3 Backend Network

```hcl
terraform {
  backend "s3" {
    bucket  = "heh-ange-chedjou-tfstate-dev-2026"
    key     = "network/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}
```

### 5.4 Application DEV

Configuration :

| Élément | Valeur |
|---|---|
| Instance | t3.micro |
| Système | Amazon Linux 2023 |
| Serveur Web | Nginx |
| Port HTTP | 80 |
| SSH entrant | Non autorisé |
| Adresse publique | Activée |

L'AMI est recherchée dynamiquement avec `aws_ami`.

L'installation de Nginx est automatisée avec `user_data`.

Le composant Application utilise un module Terraform local
réutilisable.

### 5.5 Backend Application

```hcl
terraform {
  backend "s3" {
    bucket  = "heh-ange-chedjou-tfstate-dev-2026"
    key     = "application/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}
```

### 5.6 Communication entre composants

Application récupère les outputs Network avec :

```hcl
data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = "heh-ange-chedjou-tfstate-dev-2026"
    key    = "network/terraform.tfstate"
    region = "us-east-1"
  }
}
```

Informations récupérées :

- vpc_id
- public_subnet_ids
- private_subnet_ids

### 5.7 Déploiement Application

Premier plan :

```text
Plan: 2 to add, 0 to change, 0 to destroy.
```

Ressources créées :

- 1 Security Group
- 1 instance EC2

Le serveur Nginx a répondu correctement en HTTP.

Résultat observé :

```text
HTTP/1.1 200 OK
Server: nginx/1.30.8
```

Page initiale :

```html
<h1>heh - dev</h1>
```

### 5.8 Personnalisation Nginx

La page a ensuite été personnalisée avec :

- Un thème sombre
- Un badge DEV ONLINE
- Une présentation du projet
- Des cartes AWS, Terraform, EC2 et Nginx
- Une mise en page responsive
- Le nom de l'auteur

Pour remplacer l'instance après modification du script :

```hcl
user_data_replace_on_change = true
```

Plan Terraform obtenu :

```text
Plan: 1 to add, 0 to change, 1 to destroy.
```

### 5.9 Tests Terraform

Commandes utilisées :

```bash
terraform fmt
terraform init
terraform validate
terraform plan
terraform apply
terraform output
```

Après le déploiement Network, Terraform a confirmé :

```text
No changes. Your infrastructure matches the configuration.
```

L'application Nginx a été testée avec `curl`.

### 5.10 Gestion Git

Deux branches feature ont été utilisées :

```text
feature/terraform-network-dev
feature/terraform-application-dev
```

Workflow :

1. Création de la branche feature
2. Développement
3. Validation Terraform
4. Tests AWS
5. Commit
6. Push
7. Pull Request vers main
8. Merge

Les PR Network et Application ont été fusionnées dans main.

### 5.11 Nettoyage AWS

Après les tests, les commandes suivantes ont été exécutées :

```bash
terraform destroy
```

Ordre de destruction :

1. Application
2. Network

L'utilisateur a ensuite arrêté le Learner Lab.

Les buckets S3 sont conservés pour les prochaines fiches.

La destruction a été signalée comme effectuée.
Une vérification AWS sera nécessaire à la prochaine session
pour confirmer l'absence de ressources facturables résiduelles.

## 6. Commandes utiles

### Network

```bash
cd terraform/environments/dev/network
terraform init
terraform validate
terraform plan
terraform apply
terraform output
```

### Application

```bash
cd terraform/environments/dev/application
terraform init
terraform validate
terraform plan
terraform apply
terraform output
```

### Tester Nginx

```bash
curl -i "http://$(terraform output -raw public_dns)"
```

### Détruire l'infrastructure

Depuis Application :

```bash
terraform destroy
```

Puis depuis Network :

```bash
terraform destroy
```

Toujours détruire Application avant Network.

### 6.4 CI Terraform — Fiche 3

Le workflow `.github/workflows/terraform-ci.yml` s'exécute sur les Pull Requests vers
`main`. Il vérifie statiquement les composants DEV `network` et `application` :

- formatage Terraform, initialisation et validation ;
- analyse Checkov et estimation Infracost ;
- plan Terraform pour chaque composant ;
- commentaire de synthèse sur la Pull Request, même si une étape échoue ;
- statut final `CI summary`, qui échoue si un job CI échoue.

Les identifiants AWS temporaires et la clé Infracost doivent rester dans les GitHub
Secrets (`AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_SESSION_TOKEN` et
`INFRACOST_API_KEY`). Ne jamais les inscrire dans le dépôt ou dans un commentaire.

L'application Infracost peut signaler des politiques externes qui contredisent
l'architecture imposée, notamment le type `t3.micro` et l'adresse IPv4 publique. Ces
paramètres ne doivent pas être modifiés pour faire taire une alerte sans validation de
l'enseignant ; l'écart doit être expliqué et traité avec lui.

## 7. Avancement

- [x] Fiche 1 : Préparation
- [x] Fiche 2 : Terraform DEV
- [ ] Fiche 3 : Intégration continue (workflow mis à jour ; exécution GitHub à confirmer)
- [ ] Fiche 4 : Déploiement continu
- [ ] Fiche 5 : Pipelines dynamiques et production

## 8. Sécurité

- Aucun identifiant AWS dans Git
- États Terraform stockés dans S3
- Buckets S3 chiffrés
- Versioning S3 activé
- Accès publics S3 bloqués
- SSH entrant non ouvert sur EC2
- Infrastructure détruite après les tests

## 9. Prochaine étape

Après validation du dernier run CI et du jalon de la fiche 3, la prochaine étape est la
fiche 4 : protection de `main`, durcissement des accès et déploiement statique de
staging. Le déploiement de production par pipeline dynamique est prévu à la fiche 5.

## 10. Journal IA

Les interventions de l'intelligence artificielle
sont documentées dans :

```text
journal_ia.md
```