import 'package:flutter/services.dart';

class PlatformChannels {
  // Channel names
  static const String overlayChannel = 'com.aicompanion.settaiai/overlay';
  static const String accessibilityChannel = 'com.aicompanion.settaiai/accessibility';
  static const String usageStatsChannel = 'com.aicompanion.settaiai/usage_stats';
  static const String notificationChannel = 'com.aicompanion.settaiai/notification';
  static const String batteryChannel = 'com.aicompanion.settaiai/battery';

  // Method names - Overlay
  static const String showOverlay = 'showOverlay';
  static const String hideOverlay = 'hideOverlay';
  static const String updateOverlayPosition = 'updatePosition';
  static const String canDrawOverlays = 'canDrawOverlays';
  static const String requestOverlayPermission = 'requestOverlayPermission';

  // Method names - Accessibility
  static const String isAccessibilityEnabled = 'isAccessibilityEnabled';
  static const String requestAccessibilityPermission = 'requestAccessibilityPermission';
  static const String getScreenContent = 'getScreenContent';
  static const String getCurrentApp = 'getCurrentApp';

  // Method names - Usage Stats
  static const String isUsageStatsEnabled = 'isUsageStatsEnabled';
  static const String requestUsageStatsPermission = 'requestUsageStatsPermission';
  static const String getAppUsageStats = 'getAppUsageStats';
  static const String getDailyUsageStats = 'getDailyUsageStats';

  // Method names - Notification
  static const String isNotificationListenerEnabled = 'isNotificationListenerEnabled';
  static const String requestNotificationPermission = 'requestNotificationPermission';

  // Method names - Battery
  static const String getBatteryLevel = 'getBatteryLevel';
  static const String getBatteryStatus = 'getBatteryStatus';
  static const String isCharging = 'isCharging';

  // Event streams
  static const String notificationStream = 'notificationStream';
  static const String batteryStream = 'batteryStream';
  static const String screenContentStream = 'screenContentStream';
}

class PlatformChannelManager {
  late final MethodChannel overlayChannel;
  late final MethodChannel accessibilityChannel;
  late final MethodChannel usageStatsChannel;
  late final MethodChannel notificationChannel;
  late final MethodChannel batteryChannel;

  late final EventChannel notificationEventChannel;
  late final EventChannel batteryEventChannel;
  late final EventChannel screenContentEventChannel;

  PlatformChannelManager() {
    // Initialize Method Channels
    overlayChannel = const MethodChannel(PlatformChannels.overlayChannel);
    accessibilityChannel = const MethodChannel(PlatformChannels.accessibilityChannel);
    usageStatsChannel = const MethodChannel(PlatformChannels.usageStatsChannel);
    notificationChannel = const MethodChannel(PlatformChannels.notificationChannel);
    batteryChannel = const MethodChannel(PlatformChannels.batteryChannel);

    // Initialize Event Channels
    notificationEventChannel = const EventChannel(PlatformChannels.notificationStream);
    batteryEventChannel = const EventChannel(PlatformChannels.batteryStream);
    screenContentEventChannel = const EventChannel(PlatformChannels.screenContentStream);
  }

  // Overlay Methods
  Future<bool> canDrawOverlays() async {
    try {
      final result = await overlayChannel.invokeMethod<bool>(PlatformChannels.canDrawOverlays);
      return result ?? false;
    } catch (e) {
      return false;
    }
  }

  Future<void> requestOverlayPermission() async {
    try {
      await overlayChannel.invokeMethod(PlatformChannels.requestOverlayPermission);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> showOverlay() async {
    try {
      final result = await overlayChannel.invokeMethod<bool>(PlatformChannels.showOverlay);
      return result ?? false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> hideOverlay() async {
    try {
      final result = await overlayChannel.invokeMethod<bool>(PlatformChannels.hideOverlay);
      return result ?? false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateOverlayPosition(int x, int y) async {
    try {
      final result = await overlayChannel.invokeMethod<bool>(
        PlatformChannels.updateOverlayPosition,
        {'x': x, 'y': y},
      );
      return result ?? false;
    } catch (e) {
      return false;
    }
  }

  // Accessibility Methods
  Future<bool> isAccessibilityEnabled() async {
    try {
      final result = await accessibilityChannel.invokeMethod<bool>(
        PlatformChannels.isAccessibilityEnabled,
      );
      return result ?? false;
    } catch (e) {
      return false;
    }
  }

  Future<void> requestAccessibilityPermission() async {
    try {
      await accessibilityChannel.invokeMethod(
        PlatformChannels.requestAccessibilityPermission,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<String?> getCurrentApp() async {
    try {
      return await accessibilityChannel.invokeMethod<String>(
        PlatformChannels.getCurrentApp,
      );
    } catch (e) {
      return null;
    }
  }

  // Usage Stats Methods
  Future<bool> isUsageStatsEnabled() async {
    try {
      final result = await usageStatsChannel.invokeMethod<bool>(
        PlatformChannels.isUsageStatsEnabled,
      );
      return result ?? false;
    } catch (e) {
      return false;
    }
  }

  Future<void> requestUsageStatsPermission() async {
    try {
      await usageStatsChannel.invokeMethod(
        PlatformChannels.requestUsageStatsPermission,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Map<String, dynamic>>> getAppUsageStats() async {
    try {
      final result = await usageStatsChannel.invokeMethod<List>(
        PlatformChannels.getAppUsageStats,
      );
      return result?.cast<Map<String, dynamic>>() ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> getDailyUsageStats() async {
    try {
      final result = await usageStatsChannel.invokeMethod<List>(
        PlatformChannels.getDailyUsageStats,
      );
      return result?.cast<Map<String, dynamic>>() ?? [];
    } catch (e) {
      return [];
    }
  }

  // Battery Methods
  Future<int> getBatteryLevel() async {
    try {
      final result = await batteryChannel.invokeMethod<int>(
        PlatformChannels.getBatteryLevel,
      );
      return result ?? 0;
    } catch (e) {
      return 0;
    }
  }

  Future<bool> isCharging() async {
    try {
      final result = await batteryChannel.invokeMethod<bool>(
        PlatformChannels.isCharging,
      );
      return result ?? false;
    } catch (e) {
      return false;
    }
  }

  // Event Streams
  Stream<dynamic> get notificationStream => notificationEventChannel.receiveBroadcastStream();
  Stream<dynamic> get batteryStream => batteryEventChannel.receiveBroadcastStream();
  Stream<dynamic> get screenContentStream => screenContentEventChannel.receiveBroadcastStream();
}
