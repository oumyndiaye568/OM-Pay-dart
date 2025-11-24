# OM Pay Dart

## Description

OM Pay Dart est une application en ligne de commande développée en Dart pour gérer les paiements, les transactions et les comptes via une API REST. Elle permet aux utilisateurs de s'authentifier, de consulter leur solde, d'effectuer des paiements et de gérer leurs transactions de manière sécurisée.

## Fonctionnalités

- **Authentification** : Connexion via numéro de téléphone et OTP (One-Time Password).
- **Gestion des comptes** : Consultation du solde et des informations du compte.
- **Transactions** : Affichage et gestion des transactions.
- **Paiements** : Effectuer des paiements vers des destinataires ou des marchands.
- **Interface utilisateur** : Interface console interactive pour une expérience utilisateur fluide.

## Installation

1. Assurez-vous d'avoir Dart SDK installé sur votre système (version ^3.10.0).
2. Clonez ce repository ou téléchargez les fichiers.
3. Installez les dépendances :

   ```bash
   dart pub get
   ```

4. Configurez les variables d'environnement dans le fichier `.env` :

   ```
   BASE_URL=http://127.0.0.1:8000/api
   ```

   Remplacez l'URL par celle de votre serveur API.

## Utilisation

Pour lancer l'application :

```bash
dart run bin/main.dart
```

Suivez les invites à l'écran pour vous connecter avec votre numéro de téléphone, entrer l'OTP, puis accéder au menu principal pour gérer vos comptes et effectuer des opérations.

## Structure du projet

- `bin/` : Point d'entrée de l'application.
- `lib/` : Code source principal.
  - `app/` : Logique principale de l'application.
  - `service/` : Services pour les appels API.
  - `models/` : Modèles de données.
  - `ui/` : Interfaces utilisateur console.
  - `di/` : Injection de dépendances.
- `test/` : Tests unitaires.

## Dépendances

- `http` : Pour les requêtes HTTP.
- `dotenv` : Pour la gestion des variables d'environnement.
- `path` : Pour la manipulation des chemins de fichiers.

## Développement

Pour contribuer au projet :

1. Forkez le repository.
2. Créez une branche pour vos modifications.
3. Soumettez une pull request.

## Licence

Ce projet est sous licence MIT. Voir le fichier LICENSE pour plus de détails.
