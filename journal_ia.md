# Journal d'utilisation de l'intelligence artificielle

**Projet :** Infrastructure AWS avec Terraform et GitHub Actions  
**Assistant utilisé :** Microsoft Copilot

Copilot m'a servi d'aide ponctuelle pour comprendre des erreurs, examiner des configurations et envisager des solutions. J'ai évalué ses propositions au regard du projet, puis vérifié les résultats. Les points qui restent à confirmer sont indiqués ci-dessous.

| Date et étape | Aide demandée à Copilot | Ce que j'ai compris | Mon travail et mes vérifications |
|---|---|---|---|
| Fiche 1 – Préparation | Explications pour vérifier les outils et préparer le dépôt Git. | Les versions et commandes se contrôlent dans mon environnement. | J'ai vérifié Terraform, AWS CLI et Git, puis préparé le dépôt. |
| Fiche 1 – Stockage S3 | Conseils pour créer les buckets d'état Terraform et renforcer leur sécurité. | Les noms de buckets S3 doivent être uniques dans AWS. | J'ai adapté les noms et contrôlé le versioning, le chiffrement et le blocage des accès publics. |
| Fiche 2 – Réseau | Aide à comprendre la configuration Terraform et à analyser les erreurs. | Les variables, CIDR et modules doivent correspondre à l'architecture prévue. | J'ai corrigé les CIDR, vérifié le plan puis effectué le déploiement : 19 ressources créées. |
| Fiche 2 – Application | Explications sur le lien avec le réseau et l'installation de Nginx. | `terraform_remote_state` permet de réutiliser les sorties d'un autre état. | J'ai vérifié le plan et testé l'accès HTTP : la page répondait `200 OK`. |
| Fiche 3 – Intégration continue | Relecture du workflow et explications des contrôles Terraform, Checkov et Infracost. | Un statut de synthèse aide à vérifier l'ensemble des contrôles CI. | J'ai examiné les alertes Infracost sur `t3.micro` et l'IP publique, imposés par le projet. Le workflow mis à jour reste à confirmer sur GitHub. |
| Fiche 4 – CI pour STAGING | Aide à étendre les contrôles à STAGING et à comprendre un problème de checksums. | Les lockfiles doivent inclure les checksums des plateformes utilisées par les runners. | J'ai lancé `terraform fmt` et `terraform validate` sur les quatre composants DEV et STAGING. Le run GitHub reste à vérifier après push. |
| Fiche 4 – État STAGING | Analyse du cas où l'état réseau n'existe pas encore. | Le premier plan applicatif dépend de la création préalable de l'état réseau. | J'ai vérifié le comportement prévu : seul le plan applicatif est sauté si l'état manque; les autres erreurs restent bloquantes. Tests locaux avec des réponses S3 simulées. |
| Fiche 4 – Architecture STAGING | Comparaison de solutions face aux contraintes de coût et de sécurité. | Une instance privée peut rester accessible via un répartiteur public (ALB). | J'ai retenu une instance STAGING sans IP publique derrière un ALB. Le domaine interne ne permet pas de certificat public : le HTTP et les exceptions restent à justifier. Le coût estimé (~64 $/mois) reste à confirmer. |
| Fiche 4 – Déploiement continu | Relecture du workflow DEV/STAGING et de la garde d'approbation PROD. | Le réseau doit précéder l'application et le plan appliqué doit rester traçable. | J'ai vérifié la configuration prévue. La variable `PROD_APPROVERS`, les runs GitHub et le déploiement STAGING restent à vérifier. |

Pour les derniers changements décrits ici, les vérifications effectuées sont locales : formatage et validation Terraform, analyse des workflows et tests ciblés. Je n'ai pas encore confirmé ces changements par un run GitHub Actions ou un déploiement AWS. Ils n'ont pas été poussés et aucune Pull Request n'a été créée.
