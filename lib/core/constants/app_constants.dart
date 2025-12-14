class AppConstants {
  // App Information
  static const String appName = 'Settai AI';
  static const String appVersion = '1.0.0';

  // System Monitoring
  static const Duration systemMonitoringInterval = Duration(seconds: 5);
  static const Duration usageStatsPeriod = Duration(hours: 24);

  // Battery Thresholds
  static const int lowBatteryThreshold = 20;
  static const int criticalBatteryThreshold = 10;

  // App Usage Thresholds (in minutes)
  static const int excessiveUsageWarning = 120; // 2 hours
  static const int prolongedUsageWarning = 60; // 1 hour

  // Overlay Settings
  static const int overlayDefaultX = 100;
  static const int overlayDefaultY = 100;
  static const int overlayWidth = 300;
  static const int overlayHeight = 300;

  // Animation Settings
  static const Duration emotionTransitionDuration = Duration(milliseconds: 500);
  static const Duration idleEmotionTimeout = Duration(seconds: 10);

  // Privacy Settings
  static const bool enableScreenContentMonitoring = false; // Disabled by default
  static const bool enableNotificationMonitoring = false;
  static const bool sendFullContextToAI = false; // Send only summaries

  // Performance
  static const int targetFPS = 60;
  static const int maxCachedAIResponses = 50;
}
