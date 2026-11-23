# contacts_app — Application Flutter de gestion de contacts

Projet Flutter complet réalisé selon le cours **Cour_Flutter_Kf.pptx** (18 étapes).

## Architecture (TP étapes 3–4)

```
lib/
├── main.dart                    # Point d'entrée, thème, routes, Provider
├── models/
│   └── contact.dart             # Classe Contact : fromJson, toJson, copyWith
├── services/
│   ├── contact_repository.dart  # Contrat abstrait + InMemoryRepository
│   ├── database_helper.dart     # Ouverture SQLite (openDb)
│   └── sqlite_repository.dart   # Dépôt SQLite : lister, ajouter, supprimer
├── providers/
│   └── contacts_model.dart      # ChangeNotifier (Provider)
├── screens/
│   ├── home_screen.dart         # Liste avec recherche et suppression
│   ├── add_contact_screen.dart  # Formulaire avec validation
│   └── detail_screen.dart       # Détail d'un contact
└── widgets/
    └── contact_card.dart        # Composant réutilisable (ListTile + CircleAvatar)
```

## Étapes du cours couvertes

| # | Étape | Fichier(s) |
|---|-------|-----------|
| 1 | Modéliser un contact en Dart | `models/contact.dart` |
| 2 | Créer le projet contacts_app | `pubspec.yaml` |
| 3 | Thème et identité visuelle | `main.dart` (ThemeData teal) |
| 4 | Squelette et arborescence | Architecture `lib/` |
| 5 | Widget ContactCard | `widgets/contact_card.dart` |
| 6 | HomeScreen avec Scaffold et FAB | `screens/home_screen.dart` |
| 7 | HomeScreen qui vit (StatefulWidget) | `screens/home_screen.dart` |
| 8 | AddContactScreen validé | `screens/add_contact_screen.dart` |
| 9 | Relier liste, ajout et détail | Routes dans `main.dart` |
| 10 | Modèle et dépôt en couches | `services/contact_repository.dart` |
| 11 | Liste interactive complète | `screens/home_screen.dart` (Dismissible, recherche) |
| 12 | Persistance SQLite | `services/sqlite_repository.dart` |
| 14 | Provider pour l'écran principal | `providers/contacts_model.dart` |
| 15 | Tests unitaires et de widgets | `test/app_test.dart` |

## Installation

```bash
# 1. Installer les dépendances
flutter pub get

# 2. Lancer l'application
flutter run

# 3. Lancer les tests
flutter test
```

Ou double-cliquer sur **setup.bat**.
