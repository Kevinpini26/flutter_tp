# 📱 Application Flutter - Authentification Multi-Plateformes

Application mobile développée avec Flutter intégrant Firebase Authentication avec support de multiples méthodes d'authentification.

## ✨ Fonctionnalités

- 🔐 **Email/Mot de passe** - Inscription et connexion classique
- 🔴 **Google Sign-In** - Authentification via compte Google
- 🔵 **Facebook Login** - Authentification via compte Facebook
- ⚫ **Twitter/X OAuth** - Authentification via compte Twitter/X
- 🏠 **Page d'accueil** - Affichage des informations utilisateur
- 🔄 **Session persistante** - L'utilisateur reste connecté
- 🎨 **Design moderne** - Interface épurée et responsive

## 🚀 Technologies utilisées

- **Flutter** - Framework mobile cross-platform
- **Firebase Authentication** - Gestion de l'authentification
- **Provider** - Gestion d'état
- **Google Sign-In** - OAuth 2.0 Google
- **Flutter Facebook Auth** - OAuth 2.0 Facebook
- **Twitter Login** - OAuth 1.0a Twitter/X

## 📋 Prérequis

- Flutter SDK (version 3.9.2 ou supérieure)
- Dart SDK
- Android Studio / Xcode (pour build mobile)
- Compte Firebase
- Clés API pour Google, Facebook et Twitter/X

## ⚙️ Configuration

### 1. Cloner le projet

```bash
git clone https://github.com/VOTRE_USERNAME/tp-flutter-auth.git
cd tp-flutter-auth
```

### 2. Installer les dépendances

```bash
flutter pub get
```

### 3. Configurer Firebase

#### Android
1. Créez un projet sur [Firebase Console](https://console.firebase.google.com/)
2. Ajoutez une application Android
3. Téléchargez `google-services.json`
4. Placez-le dans `android/app/google-services.json`

#### Configuration SHA-1 (pour Google Sign-In)
```bash
cd android
./gradlew signingReport
```
Copiez le SHA-1 et ajoutez-le dans Firebase Console (Project Settings → Your apps → Android app → Add fingerprint)

### 4. Configurer les clés API

#### Twitter/X
1. Copiez `lib/config/twitter_config.example.dart` → `lib/config/twitter_config.dart`
2. Obtenez vos clés sur [Twitter Developer Portal](https://developer.twitter.com/)
3. Remplacez les valeurs dans `twitter_config.dart`

#### Facebook
1. Copiez `lib/config/facebook_config.example.dart` → `lib/config/facebook_config.dart`
2. Obtenez vos clés sur [Facebook Developers](https://developers.facebook.com/)
3. Remplacez les valeurs dans `facebook_config.dart`
4. Configurez `android/app/src/main/res/values/strings.xml` avec votre App ID

### 5. Activer les méthodes d'authentification dans Firebase

1. Firebase Console → Authentication → Sign-in method
2. Activez :
   - Email/Password
   - Google (ajoutez le SHA-1)
   - Facebook (ajoutez App ID et App Secret)
   - Twitter (ajoutez API Key et API Secret)

## 🏃 Lancer l'application

### Mode développement
```bash
flutter run
```

### Build APK (Android)
```bash
flutter build apk --release
```

L'APK sera généré dans : `build/app/outputs/flutter-apk/app-release.apk`

### Build iOS
```bash
flutter build ios --release
```

## 📁 Structure du projet

```
lib/
├── config/
│   ├── twitter_config.dart          # Configuration Twitter (non commité)
│   ├── twitter_config.example.dart  # Exemple de configuration
│   ├── facebook_config.dart         # Configuration Facebook (non commité)
│   └── facebook_config.example.dart # Exemple de configuration
├── providers/
│   └── auth_provider.dart           # Gestion d'état authentification
├── screens/
│   ├── login_screen.dart            # Page de connexion
│   ├── signup_screen.dart           # Page d'inscription
│   └── home_screen.dart             # Page d'accueil
├── services/
│   └── auth_service.dart            # Service d'authentification
└── main.dart                        # Point d'entrée

assets/
└── images/
    ├── google.webp                  # Logo Google
    └── X.jpeg                       # Logo Twitter/X
```

## 🔒 Sécurité

⚠️ **IMPORTANT** : Les fichiers suivants contiennent des informations sensibles et ne sont **PAS** inclus dans ce dépôt :

- `lib/config/twitter_config.dart`
- `lib/config/facebook_config.dart`
- `android/app/google-services.json`
- `android/app/src/main/res/values/strings.xml`

Vous devez configurer vos propres clés API pour faire fonctionner l'application.

## 🐛 Problèmes connus

### Twitter/X
- Le package `twitter_login` nécessite une modification manuelle du fichier `build.gradle` dans le cache Pub
- Un namespace doit être ajouté manuellement (voir documentation)

### Google Sign-In
- Nécessite obligatoirement le SHA-1 certificate configuré dans Firebase
- Sans SHA-1, la connexion échouera silencieusement

## 📚 Documentation

- [Guide GitHub](GUIDE_GITHUB.md) - Comment mettre le projet sur GitHub
- [Firebase Documentation](https://firebase.google.com/docs)
- [Flutter Documentation](https://flutter.dev/docs)

## 👨‍💻 Auteur

Projet académique - TP Programmation Mobile

## 📄 Licence

Ce projet est un projet éducatif sans licence commerciale.

## 🙏 Remerciements

- Firebase pour l'infrastructure d'authentification
- Flutter pour le framework mobile
- Communauté open-source pour les packages utilisés
