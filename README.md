# Jobserve

Jobserve est un agenda d'entreprises et d'offres pour organiser sa recherche d'emploi, réalisé en binôme dans le cadre d'un test technique : un front Flutter (`front/`) retrouvable à jour sur la branche `feat/E1-US01-Front` et une API Spring Boot (`back/`), retrouvable sur la branche `feat/back`.

## Sommaire

1. [Présentation](#1-présentation)
2. [Fonctionnalités](#2-fonctionnalités)
3. [Architecture](#3-architecture)
4. [Modèle de données](#4-modèle-de-données)
5. [Front (Flutter)](#5-front-flutter)
6. [Back (Spring Boot)](#6-back-spring-boot)
7. [Déploiement](#7-déploiement)
8. [Sécurité](#8-sécurité)
9. [Qualité, maintenabilité, portabilité, scalabilité](#9-qualité-maintenabilité-portabilité-scalabilité)
10. [Organisation du travail](#10-organisation-du-travail)
11. [Ce qui n'est pas réalisé](#11-ce-qui-nest-pas-réalisé)

## 1. Présentation

### 1.1 Contexte

Jobserve est un agenda d'entreprises et d'offres pour organiser sa recherche d'emploi. Cette solution est faite pour ordonner ses pistes, démarches ou intérêts professionnels dans le cadre de sa recherche.

### 1.2 Principe global

- On enregistre des entreprises et des offres.
- On leur donne une note d'intérêt personnel de 1 à 10.
- Un contact dans l'entreprise ou une candidature envoyée ajoute 1 point automatiquement à la note.
- On suit chaque candidature avec un statut.
- Un indice de probabilité résume les chances de réussite selon plusieurs critères.

### 1.3 Exemple de Persona

Léa, 20 ans, cherche une alternance et jongle entre 40 offres et des démarches éparpillées. Elle veut voir d'un coup d'œil où elle en est, quelles offres ou entreprises valent le coup et lesquelles relancer.

## 2. Fonctionnalités

Statuts d'une candidature : Postulé, Relancé, Entretien, Offre reçue, Accepté, Refusé, Abandonné.

Indice de probabilité : il n'est ni un chiffre ni un pourcentage, mais un niveau en 5 catégories calculé à partir de 4 critères (contact dans l'entreprise, candidature envoyée, niveau de diplôme adapté, entretien obtenu).

| Critères remplis | Niveau | Libellé |
| --- | --- | --- |
| 0 | 1 | Peu probable |
| 1 | 2 | Probable |
| 2 | 3 | Très probable |
| 3 | 4 | Extrêmement probable |
| 4 | 5 | Fait |

(Les libellés sont à titre indicatif pour le moment...)

État actuel du projet :

- Le **front** couvre l'ensemble des écrans et des règles métier, mais travaille sur des données fictives gardées en mémoire.
- Le **back** expose une API en lecture seule sur une base MariaDB.
- Le **front** n'appelle pas encore le back.

Le détail de ce qui n'est pas fait se trouve dans la section 11.

## 3. Architecture

| Dossier | Contenu |
| --- | --- |
| `front/` | Application Flutter (web) |
| `back/` | API Spring Boot, base MariaDB et phpMyAdmin via Docker Compose |
| `.github/workflows/` | Intégration continue du front |

Ports utilisés en local :

| Service | Port | Remarque |
| --- | --- | --- |
| Front (Docker, mode développement) | 8080 | |
| Back (Spring Boot) | 8080 | Port par défaut, à définir plus tard pour éviter tout conflit local |
| MariaDB | 3506 | Redirigé vers le 3306 du conteneur |
| phpMyAdmin | 9988 | |


## 4. Modèle de données

| Entité | Champs |
| --- | --- |
| User | id, firstname, lastname, username, email, password, createdAt |
| Company | id, name, city, createdAt |
| Offer | id, rating, probability, isSpeculative, hasConnection, hasCorrectDiplomaLevel, gotJobInterview, createdAt, lastUpdatedAt |
| Application | id, appliedForAt, createdAt, lastUpdatedAt |
| Status | id, title |

Relations :

- Un utilisateur a 0 à plusieurs offres et 0 à plusieurs entreprises.
- Une entreprise a 0 à plusieurs offres.
- Une offre a 0 à 1 candidature.
- Un statut est porté par 0 à plusieurs candidatures, et une candidature n'a qu'un statut.

Écarts connus entre le diagramme de départ, le back et le front :

- Le front ajoute un champ `title` à l'offre, absent du diagramme et du back. Il est à rajouter.
- Le front représente le statut par une chaîne de caractères, le back par l'entité `Status`. Ce sera mis à jour dès que le back sera prêt. 
- Le front calcule la probabilité, alors que le back la stocke dans un entier. La stocker n'est pas utile, ce sera une mise à jour ultérieure.

## 5. Front (Flutter)

### 5.1 Technologies

| Élément | Version |
| --- | --- |
| Flutter | 3.50.2 |
| Dart | 3.14 ou plus |
| Bibliothèque d'interface | `material_ui` 1.12 |
| Analyse statique | `flutter_lints` 6 |
| Image Docker de développement | `ghcr.io/knottx/flutter:3.50.2` |

### 5.2 Organisation du code

| Chemin | Rôle |
| --- | --- |
| `front/lib/main.dart` | Point d'entrée |
| `front/lib/app.dart` | Application, clé de navigation, ouverture de l'accueil et de la connexion |
| `front/lib/style_constants.dart` | Couleurs (bleu pour les offres, vert pour les entreprises) et marge |
| `front/lib/models/` | Entreprise, offre, candidature et liste des statuts |
| `front/lib/fake_data/` | Données d'exemple : 6 entreprises, 2 offres |
| `front/lib/screens/` | Écrans |
| `front/lib/widgets/` | Composants réutilisables |
| `front/lib/rating.dart` | Calcul des notes |
| `front/lib/probability.dart` | Calcul de l'indice de probabilité |
| `front/test/` | Tests |

La navigation utilise `Navigator` sans routes nommées. Les écrans se transmettent des fonctions (`onAuthenticated`, `onLogout`) plutôt que de passer par des URL.

### 5.3 Écrans

- **Connexion et inscription** : simulées pour la démonstration. La connexion ouvre l'accueil sans vérification, l'inscription ramène à la connexion, la déconnexion revient à la connexion. L'inscription vérifie seulement que les cinq champs sont remplis et que l'e-mail contient un `@`.
- **Accueil** : deux colonnes, Offres et Entreprises, côte à côte à partir de 800 px de large et l'une sous l'autre en dessous. Chaque colonne a une recherche par texte et des filtres : tri, statut de candidature pour les offres, nombre minimum d'offres pour les entreprises.
- **Fiche offre** et **fiche entreprise** : informations, notes, modification et suppression avec confirmation.
- **Formulaires** : entreprise (nom obligatoire, ville facultative), offre (titre, entreprise, note de 1 à 10 au curseur, quatre interrupteurs), candidature (offre sans candidature, date d'envoi, statut).
- **Candidatures** : liste avec changement de statut directement sur la carte.

### 5.4 Règles métier

- Note finale d'une offre = note saisie + bonus, plafonnée à 10. Le bonus vaut +1 avec un contact dans l'entreprise et +1 avec une candidature.
- Note d'une entreprise = meilleure note finale de ses offres.
- Indice de probabilité : niveau = nombre de critères remplis + 1.
- Les offres sont triées par date de dernière mise à jour décroissante, les entreprises par date de création décroissante.
- Supprimer une entreprise supprime aussi ses offres et leurs candidatures, après confirmation.

### 5.5 Lancer le front

Prérequis : Flutter 3.50.2 et Chrome, ou Docker.

Le front à jour se trouve sur la branche `feat/E1-US01-Front`. Pour le récupérer :

```bash
git clone https://github.com/GabrielAlbinet/jobserve.git
git branch
cd jobserve
git checkout feat/E1-US01-Front
```

Puis pour lancer avec Flutter simplement :

```bash
cd front
flutter run -d web-server
```

L'adresse de l'application s'affiche dans le terminal au démarrage.

Et avec Docker :

```bash
cd front
docker compose up --build
```

L'application est alors sur http://localhost:8080. Attention : le code est copié dans l'image au moment de sa construction : si on modifie un fichier, les changements n'apparaissent qu'après `docker compose down` puis `docker compose up --build`.

### 5.6 Tests

```bash
cd front
flutter analyze
flutter test
```

15 tests automatisés :

- `test/probability_test.dart` : 4 tests sur l'indice de probabilité.
- `test/rating_test.dart` : 9 tests sur le bonus, la note finale et la note d'entreprise.
- `test/widgets_test.dart` : 2 tests sur l'accueil et sur le formulaire d'offre.

### 5.7 Intégration continue

Le workflow `.github/workflows/ci-front.yaml` (« Front CI ») se déclenche sur les pushs vers `main` et `feat/**`, et sur les pull requests vers `main`. Il installe Flutter 3.50.2, récupère les dépendances, lance `flutter analyze` et `flutter test`, puis compile avec `flutter build web`.

### 5.8 Limites du front

- Les données sont en mémoire : elles sont perdues au rechargement de la page.
- Aucun appel à l'API.
- Authentification simulée.
- Pas d'état de chargement, d'erreur ou de liste vide.

## 6. Back (Spring Boot)

Le back à jour se trouve sur la branche `feat/back`, et non sur celle du front. Pour avoir les deux parties dans le même dossier, depuis la branche du front, récupère le dossier `back/` de l'autre branche :

```bash
git checkout feat/back -- back
```

### 6.1 Technologies

| Élément | Version |
| --- | --- |
| Java | 25 |
| Spring Boot | 4.2.0 |
| Accès aux données | Spring Data JPA, Hibernate |
| Base de données | MariaDB 13.0.2 (Docker) |
| Validation | Bean Validation (`spring-boot-starter-validation`) |
| Documentation d'API | springdoc-openapi 3.2.0 |
| Outils | Lombok, Maven Wrapper |

### 6.2 Organisation du code

Le code est sous `back/src/main/java/com/jobserv/job/` :

| Package | Rôle |
| --- | --- |
| `controller` | Contrôleurs REST |
| `service` et `service/interfaces` | Interfaces de services et implémentations |
| `repository` | Dépôts Spring Data JPA |
| `entity` | Entités JPA |
| `dto` | Objets de validation des données entrantes |
| `view` | Vues Jackson (`@JsonView`) qui limitent les champs renvoyés |

### 6.3 Points d'accès

L'API ne propose pour l'instant que des lectures :

| Méthode | Chemin | Renvoie |
| --- | --- | --- |
| GET | `/api/application` | Liste des candidatures |
| GET | `/api/application/{id}` | Détail d'une candidature, avec son statut |
| GET | `/api/company` | Liste des entreprises |
| GET | `/api/company/{id}` | Détail d'une entreprise, avec ses offres |
| GET | `/api/offer` | Liste des offres |
| GET | `/api/offer/{id}` | Détail d'une offre, avec son entreprise et sa candidature |
| GET | `/api/status` | Liste des statuts |
| GET | `/api/status/{id}` | Détail d'un statut, avec ses candidatures |
| GET | `/api/user/{id}` | Détail d'un utilisateur |

La documentation interactive générée par springdoc est normalement disponible sur http://localhost:8080/swagger-ui.html, avec la description OpenAPI sur `/v3/api-docs`.

### 6.4 Configuration

La configuration est dans `back/src/main/resources/application.properties` : connexion MariaDB sur `localhost:3506`, base `db_jobserv`, utilisateur `root` avec le mot de passe `root`. Ces valeurs sont prévues pour le développement local uniquement.

### 6.5 Limites actuelles du back

- Seules les lectures (`GET`) sont exposées.
- Aucune authentification, et le mot de passe est enregistré tel quel dans `UserServiceImpl.create`.
- Pas de CORS : un navigateur ne pourra pas appeler l'API depuis un autre domaine.
- Pas de CI pour le back.

## 7. Déploiement

Ce qui existe aujourd'hui :

| Élément | État |
| --- | --- |
| Base MariaDB et phpMyAdmin en conteneurs | Fait (`back/compose.yaml`) |
| Front en conteneur | Fait, en mode développement (`front/Dockerfile`) |

## 8. Sécurité

État actuel :

- Le front n'enregistre aucun secret et n'appelle aucun service distant.
- Le back valide les données entrantes avec Bean Validation dans les DTO, mais ces DTO ne sont pas encore reliés à des points d'accès.
- Les identifiants de développement (`root` / `root`) sont dans `back/compose.yaml` et `application.properties`. Ils ne doivent jamais servir en production.
- Le `.gitignore` exclut `.env`, les fichiers `*.pem` et le dossier de données de MariaDB.

Ces manquements sont détaillés dans la section 11.

## 9. Qualité, maintenabilité, portabilité, scalabilité

- **Maintenabilité** : séparation en couches côté back (contrôleurs, services définis par des interfaces, dépôts, DTO, vues), code front découpé en écrans et composants, constantes de style communes, 15 tests côté front.
- **Portabilité** : versions figées (Flutter 3.50.2, Java 25, Maven Wrapper), bases et outils en conteneurs, image Docker du front.
- **Scalabilité** : le back ne garde aucun état de session et la base est un service séparé, ce qui permettrait d'ajouter des instances du back derrière un répartiteur de charge. Rien n'est mis en place ni mesuré à ce stade.

## 10. Organisation du travail

Au commencement du projet, voici l'organisation envisagée :

- Dépôt unique (monorepo) avec un dossier par partie. Un développeur sur le front, un sur le back.
- Une branche par fonctionnalité, fusionnée dans `develop` par pull request avec relecture croisée.
- Messages de commit du front : `feat/E<n>-US<nn>-Front : description`.
- Les contributions de chacun se suivent dans l'historique Git et dans les pull requests.

Pour le front, suite à des difficultés lors de l'écriture du code, les branches se sont faites "en escalier". La prochaine User Story naissait de la précédente. 

La branche E3-US01-Front fut créée à partir de la E2-US01-Front, et ainsi de suite. 
La branche E1-US01 (pages de connexion et d'inscription) a été traitée en dernier, le principe même d'authentification ayant été volontairement laissé à la fin du développement. Au final, cette dernière branche contenait l'ensemble du front.

Cette décision fut prise puisqu'il n'y avait qu'une personne sur le front à ce moment-ci, et qu'il était plus aisé de procéder ainsi, sans pour autant mettre en péril l'intégrité des branches principales (develop et main) du dépôt.

## 11. Ce qui n'est pas réalisé

Cette section récapitule les manquements actuels du projet, ce qui a été envisagé, omis, mais dans tous les cas : non-intégré au projet finalement.

### 11.1 État par rapport aux exigences du sujet

| Exigence | État | Détail |
| --- | --- | --- |
| Application Flutter avec au moins deux pages fonctionnelles | Partiel | Accueil, candidatures, fiches, formulaires fonctionnels en Front |
| Back en Java avec Spring Boot | Partiel | API en lecture seule |
| Communication front et back via une API | Non fait | Le front utilise des données fictives |
| Sécurisation des communications (HTTPS, TLS) | Non fait | |
| Anticiper un mécanisme de déploiement | Partiel | Envisagé seulement |
| Git collaboratif | Fait | Branches par fonctionnalité, pull requests |
| Exécuter et déployer sur un autre environnement | Partiel | Docker pour la base et le front en développement |
| Documentation, architecture, installation et déploiement dans un README | Partiel | Ce document (lancement du back non détaillé) |
| Déploiement dans le cloud (bonus) | Non fait | |
| Pipeline CI/CD (bonus) | Partiel | CI du front seulement, aucun déploiement continu |
| Tests automatisés (bonus) | Partiel | 15 tests front, 1 test de démarrage côté back |
| Authentification et autorisations sécurisées (bonus) | Non fait | |
| Logs et monitoring (bonus) | Non fait | |
| Architecture facilitant la montée en charge (bonus) | Non fait | |

### 11.2 Fonctionnalités non réalisées

#### 11.2.1 Front

- Aucun appel à l'API : les entreprises, offres et candidatures sont des listes en mémoire (`lib/fake_data/example_data.dart`) et disparaissent au rechargement.
- Connexion et inscription simulées : aucun compte réel, aucune session, aucune vérification à la connexion.
- Pas d'états de chargement, d'erreur réseau ou de liste vide.
- Les formulaires d'entreprise et d'offre ne vérifient que les champs obligatoires.
- Une candidature ne peut être liée qu'à une offre existante. Le sujet prévoit aussi la candidature spontanée liée à une entreprise : le front a seulement l'indicateur « offre spontanée ».
- L'indice de probabilité ignore le statut de la candidature pour le moment.
- Les offres sont triées par date de MaJ, les entreprises sont triées par date de création, car le modèle d'entreprise n'a pas de date de mise à jour.
- Les tests ne couvrent pas réellement toute l'application.

#### 11.2.2 Back

- Aucun point d'accès pour créer, modifier ou supprimer. Les services d'entreprise, d'offre et de candidature renvoient `null` ou `false` pour ces opérations.
- Le service utilisateur crée, modifie et supprime, mais aucun contrôleur ne l'expose.
- Aucun point d'accès de connexion.
- Base vide pour le moment.
- Contrat d'API différent du front : l'offre n'a pas de `title`, et les vues renvoyées (`view`) ne contiennent pas tous les champs que les écrans du front affichent. Les entreprises et offres exigent aussi un utilisateur propriétaire.
- Un seul test, qui vérifie le démarrage du contexte.

### 11.3 Intégration continue et livraison

Fait : le workflow « Front CI » analyse, teste et compile le front.

Non fait :

- CI du back (compilation et tests avec une base MariaDB de test).
- Construction des images Docker dans la CI.
- Livraison et déploiement continus.

### 11.4 Sécurité

#### 11.4.1 Constats sur le code actuel

- **Mots de passe en clair** : à remplacer par un hachage adaptatif comme BCrypt. Spring Security est présent dans le `pom.xml` mais commenté.

- **Identifiants de développement** : `root` / `root` dans `application.properties` et `compose.yaml`. En production, utiliser un utilisateur dédié et des secrets hors du dépôt.
- **Pas de CORS** : sans configuration, un navigateur refuse les appels du front vers une API d'une autre origine.
- **Pas d'authentification ni d'autorisations** : tous les points d'accès sont ouverts, et rien n'empêche de lire les données d'un autre utilisateur (en partant du principe que l'on a des données).
- **Swagger exposé** : `/swagger-ui.html` doit être désactivé ou protégé en production.

#### 11.4.2 Sécurité des communications

Prévu : HTTPS terminé par nginx devant le front et le back, avec TLS, redirection du port 80 vers HTTPS et en-têtes de sécurité.

### 11.5 Déploiement prévu

Principe : trois conteneurs.

1. **front** : nginx sert la version compilée de Flutter, termine le HTTPS et transmet `/api/` au back.
2. **back** : l'application Spring Boot, jamais exposée directement.
3. **db** : MariaDB avec un volume de données.

Les secrets viendraient d'un fichier `.env`, déjà ignoré par Git.

### 11.6 Pistes d'amélioration, par priorité

1. Brancher le front sur l'API et corriger le contrat de données : titre de l'offre, vues complètes.
2. Corriger les risques de sécurité : hachage des mots de passe, authentification, etc.
3. Mettre en place l'image de production, le HTTPS.
4. CI du back et construction des images dans la CI.
5. Tests : écrans de connexion et d'inscription côté front, tests d'API côté back.
