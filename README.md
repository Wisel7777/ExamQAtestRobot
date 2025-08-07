# 🔍 Projet d'Automatisation de Tests QA – Robot Framework

Ce projet regroupe une série de **tests automatisés fonctionnels et techniques** réalisés dans le cadre d’un laboratoire de qualité logicielle. Il couvre différents types de tests : API, UI Web, base de données MongoDB, et mobile APK.

## 📁 Structure du projet

```
robot-tests/
├── resources/             # Keywords & variables
├── tests/                 # Scripts des labs
│   ├── lab1_fakeStoreDB.robot
│   ├── lab2_crm_UI.robot
│   ├── lab3_ebay_api.robot
│   └── lab4_looma_mobile.robot
├── docs/                  # Cahiers de tests
├── results/               # Résultats d'exécution
├── requirements.txt       # Dépendances Python
└── README.md              # Ce document
```

## ✅ Objectifs par Lab

### 📦 Lab 1 – Tests CRUD MongoDB (FakeStoreDB)
- Tester les opérations **Create, Read, Update, Delete**.
- API utilisée : [FakeStoreAPI](https://fakestoreapi.com/docs)
- Inclut :
  - 1 test **passant**
  - 2 tests **non passants**
  - Vérification des codes HTTP, messages d'erreur, format JSON

### 🧪 Lab 2 – Tests UI Web (CRM Customer Service)
- URL cible : [CRM Playground](https://automationplayground.com/crm/index.html)
- Tests sur le formulaire de contact :
  - Soumission valide
  - Champs vides
  - Email invalide
- Pratique : **aucun XPath utilisé** (bonus de robustesse)

### 🔗 Lab 3 – Tests API REST eBay Fulfillment
- Objectif : tester l'intégration d'une startup avec eBay pour enrichir son catalogue.
- Endpoints :
  - `createShippingFulfillment`
  - `getShippingFulfillment`
  - `getShippingFulfillments`
- Inclut :
  - Authentification via **Bearer Token OAuth 2.0**
  - 1 scénario **passant**
  - 1 scénario **non passant** par endpoint

### 📱 Lab 4 – Tests mobiles APK Looma
- Application : `looma.apk`
- Tests automatisés avec **Appium** :
  - Authentification
  - Création d’un produit + consultation
- Bonus : utilisation de **Flutter Driver** (pas de XPath)

## ⚙️ Outils et Librairies

| Type de test    | Outils / Librairies                                 |
|-----------------|-----------------------------------------------------|
| Tests UI Web    | Robot Framework, SeleniumLibrary                    |
| Tests API REST  | Robot Framework, RequestsLibrary                    |
| Tests MongoDB   | Robot Framework, MongoDBLibrary (via FakeStore API) |
| Tests Mobile    | Robot Framework, AppiumLibrary, Flutter Driver      |
| Auth eBay       | OAuth2 (token via Postman ou script Python)         |

## 🛠 Installation

1. Cloner le projet :
```bash
git clone https://github.com/ton_repo/robot-tests.git
cd robot-tests
```

2. Créer un environnement Python :
```bash
python -m venv venv
source venv/bin/activate  # sous Windows : venv\Scripts\activate
```

3. Installer les dépendances :
```bash
pip install -r requirements.txt
```

## ▶️ Exécution

### Exécuter tous les tests :
```bash
robot tests/
```

### Exécuter un lab spécifique :
```bash
robot tests/lab1_fakeStoreDB.robot
```

### Générer les rapports :
```bash
rebot output.xml
```

## 🔐 Authentification eBay (Lab 3)

1. Créer une app sur : [eBay Developer Portal](https://developer.ebay.com/)
2. Obtenir client ID / secret
3. Récupérer le token :
```bash
curl -X POST https://api.ebay.com/identity/v1/oauth2/token \
  -u "CLIENT_ID:CLIENT_SECRET" \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "grant_type=client_credentials&scope=https://api.ebay.com/oauth/api_scope"
```
4. Copier le Bearer Token dans vos headers API

## 📋 Bonnes pratiques respectées

- Structure modulaire avec fichiers de ressources partagés
- Séparation claire des tests / keywords / données
- Nommage explicite des cas de tests
- Utilisation de `Setup`/`Teardown` pour initialiser les cas
- Aucun XPath utilisé en UI/mobile (plus robuste)
- Tests positifs et négatifs inclus

## 🏁 Résultats attendus

- 📄 Rapports `.html` générés après chaque exécution
- 🟢 Tous les tests du Lab 1, 2, et 3 exécutés avec succès
- 🔧 Tests mobiles fonctionnels sur un émulateur ou device réel

## 🙋 À propos

Projet dirigé par Mme SAMB dans le cadre du module *"Tests fonctionnels et automatisés"*.

Réalisé par : **[Ton Nom]**  
Date : **Août 2025**
