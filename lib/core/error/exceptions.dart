class ServerException implements Exception {
  final String message;
  ServerException({this.message = 'Server error'});

  @override
  String toString() => 'ServerException: $message';
}

class NetworkException implements Exception {
  final String message;
  NetworkException({this.message = 'Network error'});

  @override
  String toString() => 'NetworkException: $message';
}

class CacheException implements Exception {
  final String message;
  CacheException({this.message = 'Cache error'});

  @override
  String toString() => 'CacheException: $message';
}

class APIException implements Exception {
  final String message;
  final int? statusCode;

  APIException({
    required this.message,
    this.statusCode,
  });

  @override
  String toString() => 'APIException: $message (Status: $statusCode)';
}

class PermissionException implements Exception {
  final String message;
  final String? permissionType;

  PermissionException({
    required this.message,
    this.permissionType,
  });

  @override
  String toString() => 'PermissionException: $message ($permissionType)';
}

class PlatformChannelException implements Exception {
  final String message;
  final String? channelName;

  PlatformChannelException({
    required this.message,
    this.channelName,
  });

  @override
  String toString() => 'PlatformChannelException: $message ($channelName)';
}

class RiveLoadException implements Exception {
  final String message;
  final String? assetPath;

  RiveLoadException({
    required this.message,
    this.assetPath,
  });

  @override
  String toString() => 'RiveLoadException: $message ($assetPath)';
}

class StateMachineException implements Exception {
  final String message;
  final String? stateMachineName;

  StateMachineException({
    required this.message,
    this.stateMachineName,
  });

  @override
  String toString() => 'StateMachineException: $message ($stateMachineName)';
}
