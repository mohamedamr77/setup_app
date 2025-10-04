import 'package:flutter/foundation.dart';

enum LogLevel { debug, info, warning, error }

class Logger {
  static bool isEnabled = kDebugMode;

  static void log(
      String message, {
        LogLevel level = LogLevel.debug,
        String tag = 'APP',
      }) {
    if (!isEnabled) return;

    final emoji = _emojiForLevel(level);
    final levelName = level.toString().split('.').last.toUpperCase();

    debugPrint('[$tag][$levelName] $emoji $message');
  }

  static void debug(String message, {String tag = 'APP'}) =>
      log(message, level: LogLevel.debug, tag: tag);

  static void info(String message, {String tag = 'APP'}) =>
      log(message, level: LogLevel.info, tag: tag);

  static void warning(String message, {String tag = 'APP'}) =>
      log(message, level: LogLevel.warning, tag: tag);

  static void error(String message, {String tag = 'APP'}) =>
      log(message, level: LogLevel.error, tag: tag);

  static String _emojiForLevel(LogLevel level) {
    switch (level) {
      case LogLevel.debug:
        return '🐛';
      case LogLevel.info:
        return 'ℹ️';
      case LogLevel.warning:
        return '⚠️';
      case LogLevel.error:
        return '❌';
    }
  }
}