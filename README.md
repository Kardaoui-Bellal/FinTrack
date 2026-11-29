# FinTrack.JEE — Gestion du budget personnel

**Application web de gestion du budget personnel (comptes, revenus, dépenses, budgets mensuels et alertes)**
_Projet J2EE — ENSA Agadir · Filière DLA · Université Ibn Zohr · 2026-2027_

![Java](https://img.shields.io/badge/Java-21-007396?logo=openjdk&logoColor=white)
![Jakarta EE](https://img.shields.io/badge/Jakarta%20EE-9%20(Servlet%205.0)-F89820)
![Hibernate](https://img.shields.io/badge/Hibernate-6.2-59666C?logo=hibernate&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-8.x-4479A1?logo=mysql&logoColor=white)
![Tomcat](https://img.shields.io/badge/Tomcat-10.1-F8DC75?logo=apachetomcat&logoColor=black)
![Maven](https://img.shields.io/badge/Maven-WAR-C71A36?logo=apachemaven&logoColor=white)

---

## 📋 Sommaire

- [À propos](#-à-propos)
- [Fonctionnalités](#-fonctionnalités)
- [Stack technique](#-stack-technique)
- [Architecture](#-architecture)
- [Rôles & accès](#-rôles--accès)
- [Démarrage rapide](#-démarrage-rapide)
- [Structure du projet](#-structure-du-projet)
- [État d'avancement et limites](#-état-davancement-et-limites)
- [Documentation](#-documentation)

---

## 🏛 À propos

<table>
  <tr>
    <td><img src="docs/home.png" alt="Tableau de bord" width="400"></td>
    <td><img src="docs/budgets.png" alt="Budgets" width="400"></td>
    <td><img src="docs/transactions.png" alt="Transactions" width="400"></td>
  </tr>
</table>

**FinTrack.JEE** est une application web qui permet à chaque utilisateur de suivre ses finances personnelles : enregistrer ses revenus et ses dépenses, les classer par catégories, définir des plafonds mensuels et être alerté automatiquement lorsqu'un budget approche de son seuil ou le dépasse.

> Projet réalisé en binôme dans le cadre du module **J2EE** : servlets et JSP, persistance avec Hibernate (génération automatique des tables, relations `OneToMany` / `ManyToOne`), modélisation UML, authentification, CRUD et travail collaboratif avec Git/GitHub.

## ✨ Fonctionnalités

| Module                   | Description                                                                                                          |
| ------------------------ | -------------------------------------------------------------------------------------------------------------------- |
| 🔐 **Authentification**  | Inscription, connexion, déconnexion, comptes désactivables, protection des pages privées par un filtre              |
| 🏦 **Comptes**           | Comptes financiers (courant, épargne, espèces) en MAD, EUR ou USD, avec solde initial et solde courant              |
| 🏷 **Catégories**        | Catégories de revenus et de dépenses avec couleur, jeu de catégories par défaut                                     |
| 💸 **Dépenses**          | Saisie avec choix du compte, de la catégorie et du mode de paiement, contrôle du budget à chaque ajout              |
| 💰 **Revenus**           | Saisie d'un revenu avec crédit automatique du solde du compte, dans une seule transaction de base de données       |
| 📊 **Budgets mensuels**  | Un plafond par catégorie et par mois, seuil d'alerte paramétrable (80 % par défaut), unicité garantie en base       |
| 🔔 **Alertes**           | Alerte `SEUIL` puis `DEPASSEMENT`, jamais en double pour un même budget                                             |
| 📈 **Tableau de bord**   | Solde total, nombre de comptes, alertes non lues, répartition du solde par compte                                   |
| 📤 **Export CSV**        | Rapport mensuel des dépenses et revenus, compatible Excel (UTF-8 avec BOM)                                          |
| 🛡 **Administration**    | Statistiques globales, blocage / activation, changement de rôle, suppression d'utilisateurs (rôle `ADMIN`)         |

## 🛠 Stack technique

**Backend**

- [Java 21](https://openjdk.org/) — langage
- Servlets & JSP, [Jakarta EE 9](https://jakarta.ee/) (Servlet 5.0, JSTL 3.0) — couche web
- [Hibernate ORM 6.2](https://hibernate.org/orm/) (JPA 3.1) — persistance et génération du schéma
- [MySQL 8](https://www.mysql.com/) via `mysql-connector-j` 8.3.0 — base de données relationnelle
- [Maven](https://maven.apache.org/) — dépendances et packaging WAR
- [Apache Tomcat 10.1](https://tomcat.apache.org/) — conteneur de servlets

**Frontend**

- JSP — rendu côté serveur
- [Tailwind CSS](https://tailwindcss.com/) (CDN) — mise en forme
- [Lucide](https://lucide.dev/) — icônes
- Google Fonts (_Plus Jakarta Sans_)

> Les bibliothèques d'interface sont chargées par CDN : une connexion Internet est nécessaire pour l'affichage.

## 🏗 Architecture

Architecture **MVC** en couches :

```
Navigateur  →  AuthFilter  →  Servlet  →  Service / DAO  →  Hibernate  →  MySQL
                                 ↓
                                JSP  →  HTML
```

**Principes de conception clés**

- **Héritage `SINGLE_TABLE`** : `Transaction` est une classe abstraite spécialisée par `Revenu` et `Depense`, stockées dans une seule table `transactions` avec une colonne discriminante `type_transaction`. Pas de jointure pour les totaux et les rapports.
- **Montants en `BigDecimal` / `DECIMAL(12,2)`** : aucune erreur d'arrondi sur les sommes d'argent.
- **Chargement `LAZY`** par défaut, avec `JOIN FETCH` dans les requêtes d'affichage.
- **Isolation par utilisateur** : toutes les listes sont filtrées par l'identifiant de l'utilisateur en session.
- **Contraintes d'unicité en base** : e-mail d'un utilisateur, triplet (utilisateur, catégorie, mois) d'un budget, couple (budget, type) d'une alerte.
- **Post-Redirect-Get** après chaque formulaire, avec messages via les paramètres `success` / `error`.

## 🔐 Rôles & accès

| Rôle      | Accès                                                                                  |
| --------- | -------------------------------------------------------------------------------------- |
| **USER**  | Gère ses propres comptes, catégories, revenus, dépenses, budgets ; exporte ses rapports |
| **ADMIN** | Accès utilisateur, plus le panneau `/admin` (statistiques, blocage, rôles, suppression) |

> Un administrateur ne peut pas agir sur son propre compte. Un compte bloqué ne peut plus se connecter (le blocage prend effet à la connexion suivante).

## 🚀 Démarrage rapide

**Prérequis** : JDK 21, Maven, MySQL 8, Tomcat 10.1 (ou le plugin SmartTomcat dans l'IDE).

```bash
# 1. Cloner
git clone https://github.com/Kardaoui-Bellal/kardaoui-bellal-jee.git
cd kardaoui-bellal-jee

# 2. Créer la base et l'utilisateur MySQL
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS db_budget_personnel CHARACTER SET utf8mb4;"
mysql -u root -p -e "CREATE USER IF NOT EXISTS 'budget_user'@'localhost' IDENTIFIED BY 'VOTRE_MOT_DE_PASSE';"
mysql -u root -p -e "GRANT ALL PRIVILEGES ON db_budget_personnel.* TO 'budget_user'@'localhost'; FLUSH PRIVILEGES;"

# 3. Renseigner le mot de passe dans src/main/resources/hibernate.cfg.xml
#    (propriété connection.password) — et l'URL si MySQL n'écoute pas sur 3306

# 4. Compiler
mvn clean package

# 5. Déployer le WAR sur Tomcat 10.1 (ou lancer via SmartTomcat)
#    puis ouvrir http://localhost:8080/<contexte>/
```

Au premier démarrage, Hibernate crée les tables (`hbm2ddl.auto = update`). Ouvrez la page `/login` et envoyez le formulaire une fois pour déclencher la création.

### Jeu de données de démonstration (optionnel)

Un script SQL remplit la base avec 3 utilisateurs, 9 comptes, une centaine de transactions sur 3 mois, des budgets et des alertes :

```bash
mysql -u root -p --default-character-set=utf8mb4 db_budget_personnel < database/seed.sql
```

> ⚠️ Le script **vide toutes les tables** avant d'insérer. Les tables doivent déjà exister (étape ci-dessus).

| Profil          | E-mail                 | Mot de passe |
| --------------- | ---------------------- | ------------ |
| Administrateur  | `admin@fintrack.ma`    | `admin123`   |
| Utilisateur 1   | `yassine@fintrack.ma`  | `user123`    |
| Utilisateur 2   | `salma@fintrack.ma`    | `user123`    |



### Routes principales

| URL                  | Méthode   | Action                                         |
| -------------------- | --------- | ---------------------------------------------- |
| `/login`, `/logout`  | GET, POST | Connexion, déconnexion                         |
| `/register`          | GET, POST | Création d'un compte utilisateur               |
| `/views/home.jsp`    | GET       | Tableau de bord et formulaire de dépense       |
| `/comptes`           | GET, POST | Lister et créer des comptes                    |
| `/categories`        | GET, POST | Lister, créer, charger les catégories par défaut |
| `/budgets`           | GET, POST | Définir des budgets, consulter les alertes     |
| `/expenses/ajouter`  | POST      | Ajouter une dépense et vérifier le budget      |
| `/revenus`           | GET, POST | Transactions et ajout d'un revenu              |
| `/rapports`          | GET       | Export CSV (`?mois=&annee=` facultatifs)       |
| `/admin`             | GET, POST | Administration (rôle `ADMIN`)                  |

## 🚧 État d'avancement et limites

Le projet est fonctionnel pour les parcours principaux. Les limites ci-dessous sont connues et documentées dans le rapport.

**Évolutions prévues**

- 🔑 **Hachage BCrypt des mots de passe** (règle RG10) — les mots de passe sont aujourd'hui stockés en clair ; la colonne de 60 caractères est déjà dimensionnée pour un hash.
- 🗑 **Suppression contrôlée des comptes et catégories** (RG9), avec refus si des transactions y sont rattachées.
- 💳 **Débit du solde à l'ajout d'une dépense** (RG5) — seuls les revenus mettent le solde à jour pour l'instant.
- 🔒 Vérifier que le compte et la catégorie soumis appartiennent à l'utilisateur connecté, contrôler la cohérence type de catégorie / type de transaction.
- ✏️ Modification des comptes, catégories, budgets et transactions.
- 🛡 Protection CSRF, échappement des sorties JSP, vues placées sous `WEB-INF`.
- 📊 Totaux du mois, graphiques, recherche et filtrage des transactions.
- 🎨 Feuille de style Tailwind statique (au lieu du CDN) et en-tête JSP factorisé.
- 🧪 Tests unitaires (JUnit 5, Mockito).

**Points à connaître**

- Les identifiants de la base figurent dans `hibernate.cfg.xml` : ne publiez pas de vrais mots de passe.
- Les classes `DBConnection` et `TestConnection`, ainsi que les fichiers `Specialite*` et `TestServlet`, sont des restes de tests (désactivés ou inutilisés).
- La suppression d'un utilisateur par l'administrateur échoue s'il possède des données (clés étrangères).

## 📚 Documentation

| Document                          | Description                                                                 |
| --------------------------------- | --------------------------------------------------------------------------- |
| [`rapport.pdf`](docs/rapport.pdf) | Rapport complet : analyse, conception UML, réalisation, validation et tests |
| [`database/seed.sql`](database/seed.sql) | Jeu de données de démonstration                                      |

## 👥 Équipe

- **Bellal Kardaoui** — [@Kardaoui-Bellal](https://github.com/Kardaoui-Bellal)
- **Anas Ouboksim** — [@ANAS20ER](https://github.com/ANAS20ER)
- Encadrante : **Mme Bnidr Zahra**

---

<p align="center">
  <sub>Projet J2EE — ENSA Agadir · Filière Développement Logiciel et Applicatif · 2026-2027</sub>
</p>
