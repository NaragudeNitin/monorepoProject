// ignore_for_file: public_member_api_docs, sort_constructors_first, non_constant_identifier_names
import 'dart:convert';

import 'package:logger/logger.dart';

part 'code_scout_comms.dart';

typedef CodeScoutSocketLogger =
    void Function(
  bool Function(CodeScoutLoggingConfiguration configuration) shouldLog,
  OutputEvent? outputEvent,
);

class CustomFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    return true;
  }
}

class CodeScout {
  static final CodeScout i = CodeScout._i();

  CodeScout._i();

  factory CodeScout() => i;

  static late CodeScoutLoggingConfiguration _terimalLoggingConfigutation;

  static final Logger _logger = Logger(filter: CustomFilter());

  static CodeScoutSocketLogger? _codeScoutSocketLogger;

  static void bindSocketLogger(CodeScoutSocketLogger codeScoutSocketLogger) {
    _codeScoutSocketLogger = codeScoutSocketLogger;
  }

  static void unbindSocketLogger() {
    _codeScoutSocketLogger = null;
  }

  static void init({
    required CodeScoutLoggingConfiguration terimalLoggingConfigutation,
  }) {
    _terimalLoggingConfigutation = terimalLoggingConfigutation;
  }

  static void logDevTrace(
    dynamic message, {
    DateTime? dateTime,
    Object? error,
    StackTrace? stackTrace,
  }) {
    final avoidLogging =
        !_terimalLoggingConfigutation.isDebugMode ||
            !_terimalLoggingConfigutation.devTraces;

    final outputEvent = _logger.log(
      Level.trace,
      message,
      time: dateTime ?? DateTime.now(),
      error: error,
      stackTrace: stackTrace,
      onlyReturnOutput: avoidLogging,
    );

    _codeScoutSocketLogger?.call(
      (socketConfig) => socketConfig.devTraces,
      outputEvent,
    );
  }

  static void logDebug(
    dynamic message, {
    DateTime? dateTime,
    Object? error,
    StackTrace? stackTrace,
  }) {
    final avoidLogging =
        !_terimalLoggingConfigutation.isDebugMode ||
            !_terimalLoggingConfigutation.devLogs;

    final outputEvent = _logger.log(
      Level.debug,
      message,
      time: dateTime ?? DateTime.now(),
      error: error,
      stackTrace: stackTrace,
      onlyReturnOutput: avoidLogging,
    );

    _codeScoutSocketLogger?.call(
      (socketConfig) => socketConfig.devLogs,
      outputEvent,
    );
  }

  static void logNetworkCall(dynamic payload, {DateTime? dateTime}) {
    final avoidLogging =
        !_terimalLoggingConfigutation.isDebugMode ||
            !_terimalLoggingConfigutation.networkCall;

    final outputEvent = _logger.log(
      Level.info,
      payload,
      time: dateTime ?? DateTime.now(),
      onlyReturnOutput: avoidLogging,
    );

    _codeScoutSocketLogger?.call(
      (socketConfig) => socketConfig.networkCall,
      outputEvent,
    );
  }

  static void logNetworkResponse(
    dynamic response, {
    DateTime? dateTime,
    Object? error,
    StackTrace? stackTrace,
    bool success = false,
  }) {
    final avoidLogging =
        !_terimalLoggingConfigutation.isDebugMode ||
            !_terimalLoggingConfigutation.networkCall;

    final outputEvent = _logger.log(
      success ? Level.info : Level.error,
      response,
      time: dateTime ?? DateTime.now(),
      error: error,
      stackTrace: stackTrace,
      onlyReturnOutput: avoidLogging,
    );

    _codeScoutSocketLogger?.call(
      (socket_configuration) => socket_configuration.networkCall,
      outputEvent,
    );
  }

  static void logCrash(
    dynamic message, {
    DateTime? dateTime,
    required Object? error,
    required StackTrace? stackTrace,
  }) {
    final avoidLogging =
        !_terimalLoggingConfigutation.isDebugMode ||
            !_terimalLoggingConfigutation.crashLogs;

    final outputEvent = _logger.log(
      Level.fatal,
      message,
      time: dateTime ?? DateTime.now(),
      error: error,
      stackTrace: stackTrace,
      onlyReturnOutput: avoidLogging,
    );

    _codeScoutSocketLogger?.call(
      (socketConfig) => socketConfig.crashLogs,
      outputEvent,
    );
  }

  static void logError(
    dynamic message, {
    DateTime? dateTime,
    Object? error,
    StackTrace? stackTrace,
  }) {
    final avoidLogging =
        !_terimalLoggingConfigutation.isDebugMode ||
            !_terimalLoggingConfigutation.errorLogs;

    final outputEvent = _logger.log(
      Level.error,
      message,
      time: dateTime ?? DateTime.now(),
      error: error,
      stackTrace: stackTrace,
      onlyReturnOutput: avoidLogging,
    );

    _codeScoutSocketLogger?.call(
      (socketConfig) => socketConfig.errorLogs,
      outputEvent,
    );
  }

  static void logAnalytics(
    dynamic message, {
    DateTime? dateTime,
    Object? error,
    StackTrace? stackTrace,
  }) {
    final avoidLogging =
        !_terimalLoggingConfigutation.isDebugMode ||
            !_terimalLoggingConfigutation.analyticsLogs;

    final outputEvent = _logger.log(
      Level.warning,
      message,
      time: dateTime ?? DateTime.now(),
      error: error,
      stackTrace: stackTrace,
      onlyReturnOutput: avoidLogging,
    );

    _codeScoutSocketLogger?.call(
      (socketCofig) => socketCofig.analyticsLogs,
      outputEvent,
    );
  }
}

class CodeScoutLoggingConfiguration {
  bool devTraces;
  bool devLogs;
  bool networkCall;
  bool analyticsLogs;
  bool crashLogs;
  bool errorLogs;
  bool isDebugMode;

  CodeScoutLoggingConfiguration({
    this.devTraces = false,
    this.devLogs = false,
    this.networkCall = false,
    this.analyticsLogs = false,
    this.crashLogs = false,
    this.errorLogs = false,
    this.isDebugMode = false,
  });
}



