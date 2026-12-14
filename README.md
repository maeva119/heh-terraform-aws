\# Projet Terraform AWS - HEH



\## Présentation



Projet individuel d'infrastructures programmables.



Objectif : automatiser le déploiement d'une infrastructure AWS

avec Terraform et GitHub Actions.



\## Outils utilisés



\- Terraform 1.17.1

\- AWS CLI 2.41.2

\- Git 2.56.1

\- GitHub

\- AWS Academy Learner Lab



\## Environnements



Le projet comporte trois environnements :



\- DEV

\- STAGING

\- PROD



\## Backend Terraform



Les états Terraform seront stockés dans trois buckets S3

situés dans la région us-east-1.



| Environnement | Bucket |

|---|---|

| DEV | heh-ange-chedjou-tfstate-dev-2026 |

| STAGING | heh-ange-chedjou-tfstate-staging-2026 |

| PROD | heh-ange-chedjou-tfstate-prod-2026 |



Les noms initialement demandés étaient déjà utilisés.

Ils ont donc été adaptés conformément aux consignes.



\## Sécurité S3



Les trois buckets disposent des protections suivantes :



\- Versioning activé

\- Chiffrement AES256

\- Blocage des quatre types d'accès publics



\## Script d'amorçage



Le script de création des buckets se trouve dans :



scripts/create\_bucket.sh



Exécution depuis Git Bash :



```bash

bash scripts/create\_bucket.sh

```



Les buckets sont créés avant l'initialisation des backends

Terraform.



\## Sécurité Git



Le fichier .gitignore exclut notamment :



\- Les fichiers d'état Terraform

\- Le répertoire .terraform

\- Les fichiers contenant des identifiants

\- Les fichiers de variables sensibles



\## État d'avancement



\- \[x] Fiche 1 : préparation technique

\- \[ ] Fiche 2

\- \[ ] Fiche 3

\- \[ ] Fiche 4

\- \[ ] Fiche 5



