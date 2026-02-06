import 'dart:developer' as developer;

/// Níveis de log
enum LogLevel {
  verbose,
  debug,
  info,
  warning,
  error,
  wtf,
}

/// Logger profissional para o aplicativo
class Logger {
  Logger._();
  
  static bool _initialized = false;
  static LogLevel _minLevel = LogLevel.debug;
  
  /// Inicializa o logger
  static void init({LogLevel minLevel = LogLevel.debug}) {
    _initialized = true;
    _minLevel = minLevel;
  }
  
  /// Log verbose
  static void v(String message, {String? tag}) {
    _log(LogLevel.verbose, message, tag: tag);
  }
  
  /// Log debug
  static void d(String message, {String? tag}) {
    _log(LogLevel.debug, message, tag: tag);
  }
  
  /// Log info
  static void i(String message, {String? tag}) {
    _log(LogLevel.info, message, tag: tag);
  }
  
  /// Log warning
  static void w(String message, {String? tag, dynamic error, StackTrace? stackTrace}) {
    _log(LogLevel.warning, message, tag: tag, error: error, stackTrace: stackTrace);
  }
  
  /// Log error
  static void e(String message, [dynamic error, StackTrace? stackTrace, String? tag]) {
    _log(LogLevel.error, message, tag: tag, error: error, stackTrace: stackTrace);
  }
  
  /// Log wtf (what a terrible failure)
  static void wtf(String message, {String? tag, dynamic error, StackTrace? stackTrace}) {
    _log(LogLevel.wtf, message, tag: tag, error: error, stackTrace: stackTrace);
  }
  
  static String _levelEmoji(LogLevel level) {
    return switch (level) {
      LogLevel.verbose => '🔍',
      LogLevel.debug => '🐛',
      LogLevel.info => 'ℹ️',
      LogLevel.warning => '⚠️',
      LogLevel.error => '❌',
      LogLevel.wtf => '💥',
    };
  }
  
  static String _levelName(LogLevel level) {
    return switch (level) {
      LogLevel.verbose => 'VERBOSE',
      LogLevel.debug => 'DEBUG',
      LogLevel.info => 'INFO',
      LogLevel.warning => 'WARN',
      LogLevel.error => 'ERROR',
      LogLevel.wtf => 'WTF',
    };
  }

  static void _log(
    LogLevel level,
    String message, {
    String? tag,
    dynamic error,
    StackTrace? stackTrace,
  }) {
    if (!_initialized || level.index < _minLevel.index) {
      return;
    }
    
    final prefix = '[${_levelEmoji(level)} ${_levelName(level)}]';
    final tagStr = tag != null ? '[$tag]' : '';
    final output = '$prefix$tagStr $message';
    
    developer.log(
      output,
      name: 'App',
      error: error,
      stackTrace: stackTrace,
    );
  }
}
