import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure({this.message = 'An unexpected error occurred'});

  @override
  List<Object?> get props => [message];
}

// General failures
class ServerFailure extends Failure {
  const ServerFailure({super.message = 'Server error occurred'});
}

class NetworkFailure extends Failure {
  const NetworkFailure({super.message = 'No internet connection'});
}

class CacheFailure extends Failure {
  const CacheFailure({super.message = 'Cache error occurred'});
}

// AI-related failures
class APIFailure extends Failure {
  const APIFailure({super.message = 'API request failed'});
}

class AIResponseParsingFailure extends Failure {
  const AIResponseParsingFailure({super.message = 'Failed to parse AI response'});
}

class RateLimitFailure extends Failure {
  const RateLimitFailure({super.message = 'Rate limit exceeded'});
}

// Platform-related failures
class PermissionFailure extends Failure {
  const PermissionFailure({super.message = 'Permission denied'});
}

class PlatformChannelFailure extends Failure {
  const PlatformChannelFailure({super.message = 'Platform channel error'});
}

class OverlayFailure extends Failure {
  const OverlayFailure({super.message = 'Overlay operation failed'});
}

// Animation failures
class RiveLoadFailure extends Failure {
  const RiveLoadFailure({super.message = 'Failed to load Rive animation'});
}

class StateMachineFailure extends Failure {
  const StateMachineFailure({super.message = 'State machine error'});
}

// System monitoring failures
class AccessibilityServiceFailure extends Failure {
  const AccessibilityServiceFailure({super.message = 'Accessibility service not available'});
}

class UsageStatsFailure extends Failure {
  const UsageStatsFailure({super.message = 'Usage stats not available'});
}

class NotificationAccessFailure extends Failure {
  const NotificationAccessFailure({super.message = 'Notification access not granted'});
}
