/// Configuration pour l'authentification Facebook
/// 
/// INSTRUCTIONS:
/// 1. Copiez ce fichier et renommez-le en "facebook_config.dart"
/// 2. Remplacez les valeurs par vos vraies clés API obtenues depuis:
///    https://developers.facebook.com/
class FacebookConfig {
  // Remplacez par vos vraies clés Facebook
  static const String appId = 'YOUR_FACEBOOK_APP_ID';
  static const String appSecret = 'YOUR_FACEBOOK_APP_SECRET';
  
  static bool get isConfigured {
    return appId != 'YOUR_FACEBOOK_APP_ID' && 
           appSecret != 'YOUR_FACEBOOK_APP_SECRET';
  }
}

