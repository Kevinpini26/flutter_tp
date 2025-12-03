/// Configuration pour l'authentification Twitter/X
/// 
/// INSTRUCTIONS:
/// 1. Copiez ce fichier et renommez-le en "twitter_config.dart"
/// 2. Remplacez les valeurs par vos vraies clés API obtenues depuis:
///    https://developer.twitter.com/
class TwitterConfig {
  // Remplacez par vos vraies clés Twitter
  static const String apiKey = 'YOUR_TWITTER_API_KEY';
  static const String apiSecretKey = 'YOUR_TWITTER_API_SECRET';
  
  static String get redirectURI => 'twitterkit-$apiKey://';
  
  static bool get isConfigured {
    return apiKey != 'YOUR_TWITTER_API_KEY' && 
           apiSecretKey != 'YOUR_TWITTER_API_SECRET';
  }
}

