# 📱 Contacts App - Projet Mobile Flutter & FastAPI

Application de gestion de contacts développée avec **Flutter** et **FastAPI**, réalisée selon les 18 étapes du cours (`Cour_Flutter_Kf.pptx`).

---

## 🏗️ Architecture du Projet

```text
projet mobile/
├── contacts_app/               # Application Flutter
│   ├── lib/
│   │   ├── l10n/               # Internationalisation FR & AR (Étape 16)
│   │   ├── models/             # Modèle Contact (Étape 1)
│   │   ├── providers/          # Gestion d'état avec Provider (Étape 14)
│   │   ├── screens/            # Écrans (Connexion, Inscription, Liste, Ajout, Détail)
│   │   ├── services/           # SQLite, REST FastAPI, AuthService JWT (Étapes 10, 12, 13, 17)
│   │   ├── theme/              # Thème clair et sombre (Étape 3)
│   │   ├── widgets/            # ContactCard réutilisable (Étape 5)
│   │   └── main.dart           # Point d'entrée & routes
│   └── test/                   # Tests unitaires et de widgets (Étape 15)
│
├── backend/                    # API Backend avec FastAPI (Étapes 13 & 17)
│   ├── main.py                 # Endpoints REST (/login, /register, /personnes)
│   ├── models.py               # Modèles SQLAlchemy et Pydantic
│   ├── database.py             # Configuration SQLite
│   └── requirements.txt        # Dépendances Python
│
├── start_fastapi.bat           # Script de lancement du serveur FastAPI
└── .gitignore                  # Fichiers ignorés par Git
```

---

## 🚀 Démarrage Rapide

### 1. Lancer le Backend (FastAPI)
```bash
cd backend
pip install -r requirements.txt
python main.py
```
> Le serveur écoute sur `http://localhost:8000` (Documentation Swagger accessible sur `/docs`).

### 2. Lancer l'Application Mobile (Flutter)
```bash
cd contacts_app
flutter pub get
flutter run
```
> Choisissez votre plateforme de test : **Edge (Web)**, **Windows (Desktop)**, ou votre **Téléphone Android**.

---

## 🎨 Fonctionnalités Principales

* 🔐 **Authentification complète (JWT)** : Inscription et Connexion avec gestion des erreurs (`Identifiants incorrects`, `Serveur injoignable`).
* 📇 **Gestion des Contacts (CRUD)** : Consultation, ajout avec validation par formulaire, suppression par glissement (`Dismissible`), et détail du contact avec simulation d'appel.
* 💾 **Double persistance** : Supporte à la fois la base locale **SQLite** et le backend distant **FastAPI**.
* 🌐 **Bilingue** : Support complet Français et Arabe (`l10n`).
* 🧪 **Tests automatisés** : Tests unitaires du modèle et des validateurs, et tests de widgets.
