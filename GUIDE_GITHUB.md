# 📦 Guide : Mettre votre projet Flutter sur GitHub

## ⚠️ AVANT DE COMMENCER - SÉCURITÉ

**NE COMMITEZ JAMAIS vos clés API sur GitHub !**

Les fichiers suivants contiennent des informations sensibles :
- ❌ `lib/config/twitter_config.dart` (clés Twitter)
- ❌ `lib/config/facebook_config.dart` (clés Facebook)
- ❌ `android/app/google-services.json` (configuration Firebase)
- ❌ `android/app/src/main/res/values/strings.xml` (App IDs)

---

## 🎯 ÉTAPE 1 : Créer un dépôt sur GitHub

### 1.1 Aller sur GitHub
1. Allez sur https://github.com/
2. Connectez-vous (ou créez un compte si vous n'en avez pas)

### 1.2 Créer un nouveau dépôt
1. Cliquez sur le bouton **"+"** en haut à droite
2. Sélectionnez **"New repository"**
3. Remplissez :
   - **Repository name** : `tp-flutter-auth` (ou le nom de votre choix)
   - **Description** : `Application Flutter avec authentification Firebase (Google, Facebook, Twitter/X)`
   - **Visibilité** : 
     - ⚪ **Public** (visible par tout le monde)
     - ⚫ **Private** (RECOMMANDÉ - visible que par vous)
   - ❌ **NE COCHEZ PAS** "Initialize this repository with a README"
4. Cliquez sur **"Create repository"**

---

## 🔧 ÉTAPE 2 : Sécuriser vos clés API (IMPORTANT !)

### 2.1 Créer des fichiers d'exemple

Avant de commit, créez des versions "exemple" de vos fichiers sensibles :

#### Créer `lib/config/twitter_config.example.dart` :
```dart
class TwitterConfig {
  static const String apiKey = 'YOUR_TWITTER_API_KEY';
  static const String apiSecretKey = 'YOUR_TWITTER_API_SECRET';
  
  static String get redirectURI => 'twitterkit-$apiKey://';
  
  static bool get isConfigured {
    return apiKey != 'YOUR_TWITTER_API_KEY' && 
           apiSecretKey != 'YOUR_TWITTER_API_SECRET';
  }
}
```

#### Créer `lib/config/facebook_config.example.dart` :
```dart
class FacebookConfig {
  static const String appId = 'YOUR_FACEBOOK_APP_ID';
  static const String appSecret = 'YOUR_FACEBOOK_APP_SECRET';
  
  static bool get isConfigured {
    return appId != 'YOUR_FACEBOOK_APP_ID' && 
           appSecret != 'YOUR_FACEBOOK_APP_SECRET';
  }
}
```

### 2.2 Mettre à jour .gitignore

Ajoutez ces lignes à votre `.gitignore` :
```
# Fichiers de configuration sensibles
lib/config/twitter_config.dart
lib/config/facebook_config.dart
android/app/google-services.json
android/app/src/main/res/values/strings.xml

# Fichiers modifiés dans le cache Pub
.pub-cache/
```

---

## 💻 ÉTAPE 3 : Initialiser Git et Commit

Ouvrez un terminal dans le dossier de votre projet et exécutez :

### 3.1 Initialiser Git
```bash
git init
```

### 3.2 Vérifier les fichiers qui seront commités
```bash
git status
```

⚠️ **Vérifiez** que vos fichiers sensibles (avec les vraies clés) n'apparaissent PAS dans la liste !

### 3.3 Ajouter tous les fichiers
```bash
git add .
```

### 3.4 Premier commit
```bash
git commit -m "Initial commit - Application Flutter avec authentification Firebase"
```

### 3.5 Renommer la branche en main
```bash
git branch -M main
```

### 3.6 Lier au dépôt GitHub
Remplacez `VOTRE_USERNAME` et `VOTRE_REPO` par vos vraies valeurs :
```bash
git remote add origin https://github.com/VOTRE_USERNAME/VOTRE_REPO.git
```

**Exemple** :
```bash
git remote add origin https://github.com/kevinpini60/tp-flutter-auth.git
```

### 3.7 Push vers GitHub
```bash
git push -u origin main
```

Si demandé, entrez vos identifiants GitHub (ou utilisez un Personal Access Token).

---

## 📝 ÉTAPE 4 : Créer un README.md

Créez un fichier `README.md` à la racine avec :

```markdown
# Application Flutter - Authentification Multi-Plateformes

Application mobile développée avec Flutter intégrant Firebase Authentication avec support de :
- 🔐 Email/Mot de passe
- 🔴 Google Sign-In
- 🔵 Facebook Login  
- ⚫ Twitter/X OAuth

## 🚀 Prérequis

- Flutter SDK
- Firebase Project configuré
- Clés API pour Google, Facebook et Twitter/X

## ⚙️ Configuration

1. Clonez le projet
2. Copiez les fichiers d'exemple et configurez vos clés :
   - `lib/config/twitter_config.example.dart` → `twitter_config.dart`
   - `lib/config/facebook_config.example.dart` → `facebook_config.dart`
3. Ajoutez votre `google-services.json` dans `android/app/`
4. Configurez `android/app/src/main/res/values/strings.xml`

## 📦 Installation

```bash
flutter pub get
flutter run
```

## 🏗️ Build APK

```bash
flutter build apk --release
```

## 📱 Fonctionnalités

- ✅ Inscription et connexion par email
- ✅ Authentification sociale (Google, Facebook, Twitter/X)
- ✅ Gestion de session persistante
- ✅ Interface moderne et responsive
- ✅ Navigation automatique selon l'état d'authentification

## 🔒 Sécurité

Les clés API ne sont pas incluses dans ce dépôt. Configurez vos propres clés.

## 📄 Licence

Projet académique - TP Programmation Mobile
```

---

## 🎯 ÉTAPE 5 : Commit et Push du README

```bash
git add README.md
git commit -m "Ajout du README"
git push
```

---

## 🔄 COMMANDES GIT UTILES

### Voir l'état des fichiers
```bash
git status
```

### Ajouter des modifications
```bash
git add .
git commit -m "Description de vos modifications"
git push
```

### Voir l'historique
```bash
git log
```

### Créer une nouvelle branche
```bash
git checkout -b nom-de-la-branche
```

---

## ✅ CHECKLIST FINALE

Avant de push, vérifiez :

- [ ] `.gitignore` configuré correctement
- [ ] Fichiers sensibles exclus (twitter_config.dart, facebook_config.dart, etc.)
- [ ] Fichiers `.example` créés
- [ ] README.md créé
- [ ] Dépôt GitHub en **Private** (si vous avez des clés sensibles commitées par erreur)
- [ ] Premier commit fait
- [ ] Push vers GitHub réussi

---

## 🆘 EN CAS DE PROBLÈME

### Si vous avez commité des clés par erreur

1. **NE PANIQUEZ PAS** mais agissez vite !
2. Changez immédiatement vos clés API sur :
   - Firebase Console
   - Facebook Developers
   - Twitter Developer Portal
3. Supprimez le dépôt GitHub et recréez-en un nouveau
4. Ou utilisez :
   ```bash
   git filter-branch --force --index-filter \
     "git rm --cached --ignore-unmatch lib/config/twitter_config.dart" \
     --prune-empty --tag-name-filter cat -- --all
   ```

### Authentification GitHub refusée

Utilisez un **Personal Access Token** au lieu du mot de passe :
1. GitHub → Settings → Developer settings → Personal access tokens
2. Generate new token (classic)
3. Cochez "repo"
4. Utilisez ce token comme mot de passe

---

Bon courage ! 🚀

