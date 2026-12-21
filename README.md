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
| GitHub Actions | CI sur les Pull Requests et CD après fusion dans `main` |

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
|-- .github/
|   |-- workflows/
|       |-- terraform-ci.yml
|       |-- terraform-cd.yml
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
|
|       |-- staging/
|           |-- network/
|           |-- application/
```

Les fichiers `.terraform.lock.hcl` générés par Terraform
doivent également être conservés dans Git.

STAGING est configuré dans le dépôt pour être déployé par le CD de la fiche 4.
PROD sera ajouté avec le pipeline dynamique de la fiche 5.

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

### CI Terraform — Fiches 3 et 4

Le workflow `.github/workflows/terraform-ci.yml` s'exécute sur les Pull Requests vers
`main`. Il vérifie les composants `network` et `application` pour DEV et STAGING :

- formatage Terraform, initialisation et validation ;
- analyse Checkov et estimation Infracost ;
- plan Terraform pour les composants dont les états distants requis sont disponibles ;
- commentaires de résultats séparés par environnement et composant, y compris si une
  étape échoue ;
- statut final `check` (`alls-green`), qui échoue si un job CI échoue.

Lors du premier passage avant le déploiement STAGING, le plan de son composant
`application` est explicitement ignoré si l'état S3 de `network` n'existe pas encore.
Le commentaire de PR indique cette raison. Les erreurs d'accès au bucket ou à AWS
restent bloquantes. Après le premier déploiement CD du réseau STAGING, les prochains
runs CI peuvent aussi planifier l'application.

Les identifiants AWS temporaires et la clé Infracost doivent rester dans les GitHub
Secrets (`AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_SESSION_TOKEN` et
`INFRACOST_API_KEY`). Ne jamais les inscrire dans le dépôt ou dans un commentaire.
Les fichiers `.terraform.lock.hcl` incluent les checksums Linux des runners GitHub et
Windows pour le développement local ; l'initialisation CI les utilise en lecture seule.

En STAGING, l'application reste accessible en HTTP depuis Internet via un ALB public,
tandis que l'instance EC2 est placée dans un sous-réseau privé sans IPv4 publique.
L'instance utilise `t4g.small` et une AMI Amazon Linux 2023 ARM64. L'ALB répartit le
trafic vers Nginx sur l'instance ; l'accès sortant de cette dernière passe par la NAT
Gateway. L'URL d'accès est disponible avec `terraform output -raw application_url`.

Faute de domaine public validable pour ACM, le listener STAGING reste en HTTP. Les
contrôles Infracost/Checkov qui exigent HTTPS, WAF, journaux d'accès ou protection contre
la suppression font l'objet d'exceptions explicites pour cet environnement éducatif.
Cette exception ne convient pas à PROD ; une exposition de production exige un domaine,
TLS et les contrôles de sécurité correspondants.

### Déploiement continu — Fiche 4

Le workflow `.github/workflows/terraform-cd.yml` se déclenche après un push sur `main`.
Pour chacun des environnements actuellement configurés (DEV et STAGING), il déploie
`network` avant `application` :

1. `terraform init` puis génération du plan ;
2. conservation du plan comme artefact du run pendant un jour ;
3. résumé lisible des changements ;
4. application du même fichier de plan ;
5. affichage des outputs Terraform dans le résumé du workflow.

Les exécutions CD sont sérialisées pour éviter plusieurs opérations simultanées sur les
états. L'approbation par `trstringer/manual-approval` est conditionnée à PROD et placée
après l'artefact du plan, avant l'apply. Elle requiert une approbation minimale et attend
au plus 60 minutes. La variable de dépôt `PROD_APPROVERS` devra contenir les comptes
GitHub autorisés avant l'ajout de PROD à la matrice en fiche 5. PROD n'est pas encore
déployé par ce pipeline.

Les plans peuvent contenir des valeurs sensibles : les artefacts restent accessibles
depuis le run GitHub et leur rétention est limitée à un jour. L'approbation de Pull Request
avant le merge a été testée séparément ; le test live de l'action d'approbation CD reste à
effectuer.

### Configuration STAGING

Les racines Terraform se trouvent sous `terraform/environments/staging/`. Elles
réutilisent le module applicatif existant et conservent des états distincts pour le réseau
et l'application. Les paramètres sont :

| Paramètre | Valeur |
|---|---|
| Région | `us-east-1` |
| VPC | `10.20.0.0/16` |
| Sous-réseaux publics | `10.20.101.0/24`, `10.20.102.0/24` |
| Sous-réseaux privés | `10.20.1.0/24`, `10.20.2.0/24` |
| NAT Gateway | Une passerelle partagée |
| Instance | `t3.small` |
| Bucket d'état | `heh-ange-chedjou-tfstate-staging-2026` |

Le nom du bucket reprend celui déjà créé par le script d'amorçage du dépôt, les noms
courts imposés étant globalement uniques dans S3. Le déploiement STAGING et le test HTTP
ne sont pas encore confirmés : ils devront être vérifiés après le push et le merge de cette
branche.

## 7. Avancement

- [x] Fiche 1 : Préparation
- [x] Fiche 2 : Terraform DEV
- [ ] Fiche 3 : CI étendue à STAGING ; exécution GitHub à confirmer
- [ ] Fiche 4 : configurations CI/CD et STAGING ajoutées ; déploiement et vérifications AWS à confirmer
- [ ] Fiche 5 : Pipelines dynamiques et production

## 8. Sécurité

- Aucun identifiant AWS dans Git
- États Terraform stockés dans S3
- Buckets S3 chiffrés
- Versioning S3 activé
- Accès publics S3 bloqués
- Aucun accès SSH entrant ; HTTP uniquement en entrée
- Sortie du Security Group conforme à l'architecture demandée
- Plans CD accessibles comme artefacts à rétention d'un jour
- L'infrastructure DEV a été détruite après ses tests ; STAGING reste à déployer et à détruire après validation

## 9. Prochaine étape

Après le push et le merge de cette branche, vérifier le run CI, le déploiement automatique
de STAGING et l'accès HTTP à Nginx. Tester séparément l'action d'approbation CD avec la
condition temporairement forcée, puis la rétablir à PROD uniquement. La protection de
`main` et l'approbation de Pull Request ont déjà été testées. La création et le déploiement
de PROD restent prévus pour la fiche 5.

## 10. Journal IA

Les interventions de l'intelligence artificielle
sont documentées dans :

```text
journal_ia.md
```