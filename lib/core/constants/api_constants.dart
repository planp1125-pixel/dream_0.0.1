class APIConstants {
  // Gemini API Configuration
  static const String geminiApiKey = String.fromEnvironment(
    'GEMINI_API_KEY',
    defaultValue: '', // Add your Gemini API key here or pass via --dart-define
  );

  static const String geminiModel = 'gemini-2.0-flash-exp';
  static const String geminiBaseUrl = 'https://generativelanguage.googleapis.com';

  // Claude API Configuration (Future use)
  static const String claudeApiKey = String.fromEnvironment(
    'CLAUDE_API_KEY',
    defaultValue: '',
  );

  static const String claudeModel = 'claude-sonnet-4.5-20250929';
  static const String claudeBaseUrl = 'https://api.anthropic.com';

  // API Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Rate Limiting
  static const int maxRequestsPerMinute = 10;

  // Cache Duration
  static const Duration responseCacheDuration = Duration(minutes: 5);
}
