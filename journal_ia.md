# Journal d'utilisation de l'intelligence artificielle

## Informations générales

**Auteur :** CHEDJOU WOKAM Ange  
**Projet :** Infrastructure AWS avec Terraform et GitHub Actions  
**Assistant utilisé :** Microsoft Copilot  
**Fiches concernées :** 1 à 4

## Objectif du journal

Ce document retrace les principales interventions de l'IA
pendant la réalisation du projet.

Pour chaque intervention sont indiqués :

- Le contexte
- La demande adressée à l'IA
- L'aide apportée
- Les modifications réalisées
- Les vérifications effectuées
- Le résultat obtenu

Les formulations des demandes sont synthétisées.
Elles ne constituent pas systématiquement des citations
littérales des prompts originaux.

# FICHE 1 : PRÉPARATION

## Intervention 1 : Vérification des outils

**Demande :**
Accompagnement pour préparer l'environnement de travail.

**Aide IA :**
Proposition des commandes de vérification de Terraform,
AWS CLI et Git.

**Commandes :**

```bash
terraform version
aws --version
git --version
```

**Résultat :**

- Terraform 1.17.1
- AWS CLI 2.41.2
- Git 2.56.1

**Validation :**
Commandes exécutées localement sur Windows.

## Intervention 2 : Configuration GitHub

**Demande :**
Création et préparation du dépôt GitHub.

**Aide IA :**
Explication du clonage, des commits et des commandes Git.

**Commandes utilisées :**

```bash
git clone https://github.com/maeva119/heh-terraform-aws.git
git status
git add
git commit
git push
```

**Résultat :**
Dépôt GitHub opérationnel.

## Intervention 3 : Création du .gitignore

**Demande :**
Protéger le dépôt contre la publication de fichiers sensibles.

**Aide IA :**
Proposition du contenu du fichier .gitignore.

**Éléments protégés :**

- États Terraform
- Plans Terraform
- Identifiants AWS
- Fichiers de variables sensibles
- Répertoires Terraform locaux

**Validation :**
Vérification avec Git.

## Intervention 4 : Création des buckets S3

**Demande :**
Automatiser la création des buckets S3.

**Aide IA :**
Génération du script scripts/create_bucket.sh.

**Fonctions du script :**

- Création des buckets
- Activation du versioning
- Chiffrement AES256
- Blocage des accès publics

**Validation :**
Exécution dans Git Bash.

## Intervention 5 : Résolution de BucketAlreadyExists

**Problème :**
Le nom initial heh-tfstate-dev était indisponible.

**Aide IA :**
Explication de l'unicité mondiale des noms S3.

**Correction :**
Utilisation de noms plus spécifiques.

**Résultat :**
Création des trois buckets.

## Intervention 6 : Vérification S3

**Demande :**
Contrôler les paramètres de sécurité.

**Aide IA :**
Proposition de commandes AWS CLI.

**Commandes :**

```bash
aws s3 ls
aws s3api get-bucket-versioning
aws s3api get-bucket-encryption
aws s3api get-public-access-block
```

**Résultat :**
Versioning, chiffrement et blocage public confirmés.

## Intervention 7 : Documentation

**Demande :**
Préparer le README et le journal IA.

**Aide IA :**
Rédaction et structuration de la documentation.

**Validation :**
Fichiers enregistrés et versionnés dans Git.

# FICHE 2 : TERRAFORM

## Intervention 8 : Organisation Terraform

**Demande :**
Organiser le projet avec des branches feature et des PR.

**Aide IA :**
Proposition d'une séparation Network/Application.

**Résultat :**
Création d'une structure modulaire et de branches Git.

## Intervention 9 : Backend S3 Network

**Demande :**
Configurer le stockage distant Terraform.

**Aide IA :**
Proposition de la configuration backend S3.

**Résultat :**
Initialisation réussie du backend Network.

## Intervention 10 : Variables Terraform

**Demande :**
Comprendre et renseigner les variables HCL.

**Aide IA :**
Explication des variables, des types et des fichiers tfvars.

**Correction importante :**
Des CIDR initialement proposés ne correspondaient pas
aux valeurs attendues.

Les paramètres ont été corrigés avant le déploiement.

**Validation :**
terraform fmt et terraform validate.

## Intervention 11 : Module VPC

**Demande :**
Corriger et compléter le module VPC.

**Aide IA :**
Correction des références aux variables et de la configuration
du module terraform-aws-modules/vpc/aws.

**Résultat :**
Plan Terraform prévoyant 19 ressources.

## Intervention 12 : Analyse du plan

**Demande :**
Vérifier les ressources avant déploiement.

**Aide IA :**
Proposition de commandes permettant d'analyser le plan JSON.

**Validation :**
Contrôle des types de ressources et des CIDR.

**Résultat :**
19 ressources prévues, architecture cohérente.

## Intervention 13 : Déploiement Network

**Demande :**
Accompagnement pour déployer le réseau.

**Aide IA :**
Explication de terraform plan, apply et output.

**Résultat :**

```text
Apply complete! Resources: 19 added, 0 changed, 0 destroyed.
```

**Validation :**
Terraform plan sans changement après déploiement.

## Intervention 14 : Pull Request Network

**Demande :**
Organiser le développement avec GitHub Flow.

**Aide IA :**
Proposition des commandes de commit, push et PR.

**Résultat :**
PR Network fusionnée dans main.

## Intervention 15 : Backend Application

**Demande :**
Créer un état Terraform indépendant pour Application.

**Aide IA :**
Configuration du backend S3 Application.

**Résultat :**
Backend initialisé.

## Intervention 16 : terraform_remote_state

**Demande :**
Relier Application au réseau existant.

**Aide IA :**
Explication et proposition du bloc terraform_remote_state.

**Résultat :**

```text
data.terraform_remote_state.network: Read complete
```

**Validation :**
terraform plan sans erreur.

## Intervention 17 : Security Group et EC2

**Demande :**
Corriger les ressources Terraform Application.

**Aide IA :**
Correction des règles HTTP, du Security Group EC2,
de l'adresse IP publique et des sorties réseau.

**Résultat :**
Configuration permettant le déploiement de l'instance.

## Intervention 18 : Script Nginx

**Demande :**
Créer un script d'installation Nginx.

**Aide IA :**
Proposition d'un script Bash utilisant dnf et systemctl.

**Résultat :**
Installation automatisée de Nginx via user_data.

## Intervention 19 : AMI et module Application

**Demande :**
Compléter l'appel du module Application.

**Aide IA :**
Proposition du bloc module et de la recherche dynamique
de l'AMI Amazon Linux 2023.

**Résultat :**
Plan prévoyant deux ressources.

## Intervention 20 : Test HTTP

**Demande :**
Vérifier le fonctionnement de l'application.

**Aide IA :**
Proposition de la commande curl.

**Résultat :**

```text
HTTP/1.1 200 OK
```

La page affichait :

```html
<h1>heh - dev</h1>
```

## Intervention 21 : Personnalisation Web

**Demande :**
Améliorer l'apparence de la page Nginx.

**Aide IA :**
Génération d'une page HTML/CSS responsive.

**Modifications :**

- Thème sombre
- Cartes de technologies
- Badge DEV ONLINE
- Présentation du projet
- Signature de l'auteur

**Modification Terraform :**

```hcl
user_data_replace_on_change = true
```

**Résultat :**
Plan prévoyant le remplacement de l'instance EC2.

## Intervention 22 : Pull Request Application

**Demande :**
Finaliser le versionnement du composant Application.

**Aide IA :**
Accompagnement Git et Pull Request.

**Résultat :**
PR Application fusionnée dans main.

## Intervention 23 : Nettoyage AWS

**Demande :**
Terminer la fiche 2 et limiter les coûts.

**Aide IA :**
Explication de l'ordre de destruction.

**Actions déclarées par l'utilisateur :**

```bash
terraform destroy
```

Exécution dans :

1. Application
2. Network

Le Learner Lab a ensuite été arrêté.

## Intervention 24 : Documentation finale

**Demande :**
Mettre à jour le README, le journal IA et produire
un bilan détaillé des fiches 1 et 2.

**Aide IA :**
Synthèse du travail réalisé, des commandes,
des problèmes et des résultats.

**Validation attendue :**
Relecture personnelle et commit des documents.

# FICHE 3 : INTÉGRATION CONTINUE

## Intervention 25 : Relecture et correction du workflow CI

**Demande :**
Vérifier le workflow GitHub Actions par rapport à la fiche 3, corriger les éléments
manquants et mettre à jour la documentation.

**Aide IA :**
Relecture du workflow existant et aide à compléter le plan des deux composants, le
commentaire de résultats sur la Pull Request exécuté même après un échec, et le job de
synthèse `alls-green`.

**Modifications à vérifier :**

- Le workflow vérifie `network` et `application` pour l'environnement DEV.
- Les rapports Checkov, Infracost et Terraform Plan sont présentés dans le commentaire.
- Le job de synthèse `check` (`alls-green`) résume l'état des jobs CI et doit être le statut de référence.
- Le dossier `.external_modules/` généré par Checkov est ignoré par Git.
- Le README décrit maintenant la CI et l'avancement.

**Vérifications :**

La validation GitHub du workflow mis à jour reste à effectuer après son push. Le run
précédent vert concernait la version antérieure du workflow et ne valide pas ces
modifications.

L'application Infracost a aussi signalé des politiques externes contre `t3.micro` et
l'adresse IPv4 publique, deux paramètres imposés par l'architecture du projet. Ils ne
doivent pas être changés sans accord de l'enseignant ; cette divergence doit être
expliquée au jalon.

# FICHE 4 : DÉPLOIEMENT CONTINU ET STAGING

## Intervention 26 : Extension de la CI à STAGING

**Demande :**
Étendre les contrôles CI aux composants réseau et application de STAGING.

**Aide IA :**
Mise à jour de la matrice d'environnement, utilisation des lockfiles en lecture seule et
correction de l'identification des commentaires PR afin que chaque environnement et
composant conserve son propre résultat.

**Vérifications :**

- Analyse syntaxique des workflows YAML.
- `terraform fmt -check -recursive terraform`.
- `terraform init -backend=false` et `terraform validate` pour les quatre composants DEV
  et STAGING.
- Le run GitHub de la branche reste à effectuer après le push.

## Intervention 27 : Configuration Terraform STAGING

**Demande :**
Ajouter les composants réseau et application STAGING en réutilisant le code existant.

**Aide IA :**
Ajout des racines Terraform STAGING, des paramètres propres à l'environnement et des
lockfiles de providers. Le bucket S3 configuré est le nom déjà présent dans le script
d'amorçage du dépôt : `heh-ange-chedjou-tfstate-staging-2026`. La configuration
Application lit désormais le bucket d'état réseau depuis `state_bucket`.

Le Security Group a également été aligné sur l'architecture : HTTP uniquement en entrée
et trafic sortant autorisé. L'exception Checkov correspondante est documentée dans le
code.

**Vérifications :**

Les configurations ont passé `terraform validate`. Aucun `terraform plan`, `apply`, test
HTTP ni déploiement AWS n'a été exécuté dans cette intervention.

## Intervention 28 : Workflow CD et approbation PROD

**Demande :**
Adapter le déploiement continu à DEV et STAGING, préparer la garde d'approbation PROD
et conserver la traçabilité du plan.

**Aide IA :**
Mise à jour du workflow déclenché sur `main` : réseau avant application, plan présenté au
résumé, artefact de plan conservé un jour, application du même plan, outputs dans le
résumé et sérialisation des exécutions. L'étape `trstringer/manual-approval` ne s'exécute
que si l'environnement vaut `prod`, avec un délai de 60 minutes et un approbateur
différent de l'initiateur.

**À configurer ou vérifier :**

- Définir la variable GitHub `PROD_APPROVERS` avant d'ajouter PROD au pipeline.
- Après push/merge, vérifier les runs CI/CD et le déploiement STAGING.
- Vérifier l'accès HTTP à Nginx et détruire les ressources STAGING après collecte des
  preuves.
- Tester l'action d'approbation CD avec une condition temporairement forcée, puis
  rétablir la condition PROD uniquement. L'approbation de Pull Request au merge est un
  contrôle distinct et a déjà été testée.

## Intervention 29 : Correction des checksums Terraform en CI

**Problème :**
Les quatre jobs Terraform échouaient sur `terraform validate` avec un message indiquant
que le provider AWS 6.75.0 installé ne correspondait pas aux checksums du lockfile.

**Cause identifiée :**
Les lockfiles avaient été initialisés depuis Windows et ne contenaient pas le hash `h1`
spécifique au provider `linux_amd64` utilisé par les runners GitHub.

**Correction :**
Ajout des checksums officiels pour `linux_amd64` et `windows_amd64` dans chacun des
quatre lockfiles, sans changer la version du provider. La CI conserve `-lockfile=readonly`.

**Vérifications :**

- `terraform fmt -check -recursive terraform` passe.
- Pour les composants réseau et application de DEV et STAGING, les commandes suivantes
  passent :

  ```bash
  terraform init -backend=false -input=false -lockfile=readonly
  terraform validate
  ```

- Le run GitHub doit être relancé après le push pour confirmer le correctif sur les runners
  Linux.

## Intervention 30 : Bootstrap de l'état réseau STAGING en CI

**Problème :**
Le job CI `STAGING/application` échouait pendant Terraform Plan, car
`terraform_remote_state` ne trouvait pas encore `network/terraform.tfstate`. C'est
attendu avant le premier merge : le CD ne crée cet état qu'après la fusion dans `main`.

**Correction :**
Le workflow vérifie l'existence du bucket puis de l'objet d'état réseau STAGING. Si
l'objet n'existe pas encore, il saute uniquement le plan de `STAGING/application` et
l'indique dans le commentaire PR. Les autres contrôles continuent. Une erreur de
permission ou tout autre échec AWS reste bloquant ; les autres environnements et
composants ne changent pas.

Après le premier déploiement CD du réseau STAGING, les futurs runs CI doivent planifier
l'application normalement.

**Vérifications :**

- Analyse YAML et syntaxe Bash de l'étape de contrôle.
- Tests locaux avec des réponses S3 simulées : état présent, état absent et accès refusé.
- Le run GitHub doit être relancé après le push pour vérifier le bootstrap réel.

## Intervention 31 : Conformité aux politiques Infracost en STAGING

**Problème :**
Le check Infracost Cloud bloquait la PR sur deux politiques pour
`module.application.aws_instance.app_instance` :

- FinOps : remplacer `t3.small` par une instance Graviton `t4g.small`.
- Sécurité : ne pas associer d'adresse IPv4 publique à l'instance EC2.

Le service Nginx doit toutefois rester accessible depuis Internet.

**Correction :**
L'instance STAGING passe dans un sous-réseau privé, sans IP publique, et utilise une
AMI Amazon Linux 2023 ARM64. Un ALB public dans les sous-réseaux publics reçoit le trafic
HTTP et le transmet à Nginx ; le groupe de sécurité de l'instance n'autorise ce trafic
que depuis celui de l'ALB. DEV conserve son architecture existante.

Le domaine fourni (`staging.tf.lan`) n'étant pas publiquement validable, aucun certificat
ACM public ne peut être demandé. Le listener reste en HTTP par exception ; les contrôles
Checkov relatifs à HTTPS, WAF, aux journaux d'accès et à la protection contre la
suppression sont explicitement ignorés pour STAGING. L'issue Infracost ELB.1 doit être
dismissed/snoozed via le commentaire `@infracost help` sur la PR.

L'URL de l'application est exposée par la sortie Terraform `application_url`. Le dernier
rapport Infracost chiffre l'ajout de STAGING à environ 64 $/mois avant trafic variable,
dont environ 32 $ pour l'application et 33 $ pour la NAT Gateway.

**Vérifications :**

- `terraform fmt -check -recursive terraform`.
- `terraform init` et `terraform validate` pour les composants application DEV et STAGING.
- Checkov sur les deux composants application.
- Le résultat final du check Infracost Cloud reste à confirmer sur le run GitHub.

# BILAN DE L'UTILISATION DE L'IA

L'IA a été utilisée pour :

- Expliquer des concepts techniques
- Générer des exemples de code
- Corriger du code Terraform
- Proposer des scripts Bash
- Générer une page HTML/CSS
- Analyser des erreurs
- Préparer les commandes de vérification
- Structurer la documentation

Les opérations AWS (plan réel, apply, vérification HTTP et destruction) restent à
effectuer par l'utilisateur dans son propre environnement. L'IA a créé la branche locale
`feature/fiche-4-cd-security` et modifié les fichiers du dépôt, mais n'a effectué ni push,
ni Pull Request, ni merge.

Les vérifications locales de cette intervention ont porté sur Terraform :
`terraform fmt -check -recursive terraform`, `terraform init -backend=false`,
`terraform validate`, l'analyse syntaxique YAML et l'ordre des étapes du workflow.
Aucun run GitHub Actions, Checkov/Infracost distant ni déploiement AWS n'a été exécuté
pour cette branche.