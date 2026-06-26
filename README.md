# Clinique N — Application Médecin/Clinique (Flutter)

![Flutter](https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter) ![Dart](https://img.shields.io/badge/Dart-3.x-blue?logo=dart) ![License](https://img.shields.io/badge/License-MIT-yellow)

Application mobile Flutter dédiée aux **médecins et administrateurs de clinique** de la plateforme Clinique N.
Permet la gestion des rendez-vous, des patients, des consultations, des revenus et des analyses d'activité.

---

## Fonctionnalités

- **Gestion des RDV** — Voir, accepter, annuler et reprogrammer les rendez-vous
- **Gestion des patients** — Dossiers patients, historique des consultations
- **Consultations (Encounters)** — Création et suivi des actes médicaux
- **Services & médecins** — Gérer le catalogue de services, les médecins rattachés
- **Revenus & paiements** — Tableau de bord financier, historique des encaissements
- **Statistiques** — Graphiques d'activité, taux de remplissage, analytics
- **Profil clinique** — Galerie, informations de la clinique, paramètres

---

## Prérequis

- Flutter 3.x+
- Dart 3.x+
- Android Studio ou Xcode (pour les émulateurs)
- Backend Clinique N démarré (`http://localhost:8000`)

---

## Installation

```bash
# Cloner le dépôt
git clone https://github.com/roland171993/clinique-n-mobile.git
cd clinique-n-mobile/vendor

# Installer les dépendances
flutter pub get

# Configurer l'URL de l'API dans lib/configs.dart
# const BASE_URL = 'https://api.clinique-n.com';

# Lancer sur émulateur ou appareil
flutter run
```

---

## Build

```bash
# APK Android (debug)
flutter build apk --debug

# APK Android (release)
flutter build apk --release

# iOS (release)
flutter build ios --release
```

---

## Tests

```bash
flutter test
```

---

## Structure du projet

```
lib/
├── api/           # Appels API REST (auth, doctor, clinic, core)
├── components/    # Widgets réutilisables
├── configs.dart   # Configuration (URL API, constantes)
├── locale/        # Internationalisation
├── main.dart      # Point d'entrée
├── screens/       # Écrans de l'application
│   ├── appointment/   # Gestion des rendez-vous
│   ├── auth/          # Connexion, profil
│   ├── clinic/        # Cliniques
│   ├── doctor/        # Médecins
│   ├── encounter/     # Consultations
│   ├── home/          # Tableau de bord
│   ├── patient/       # Gestion des patients
│   ├── payout/        # Paiements & reversements
│   └── service/       # Services médicaux
└── utils/             # Utilitaires, helpers
```

---

## License

MIT © 2024 Clinique N
