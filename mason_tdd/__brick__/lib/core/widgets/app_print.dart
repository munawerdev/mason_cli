import 'dart:convert';
import 'dart:developer' as developer;

abstract final class AppPrint {
  static void log(Object? message, {int level = 0}) =>
      developer.log('$message', name: 'app', level: level);

  static void error(Object? message) => log(message, level: 1000);
  static void success(Object? message) => log('✅ $message', level: 800);
  static void warning(Object? message) => log(message, level: 900);
  static void info(Object? message) => log(message, level: 800);
  static void debug(Object? message) => log(message, level: 500);

  static void json(Object? value) {
    try {
      log(const JsonEncoder.withIndent('  ').convert(value));
    } on Object catch (error) {
      log('Failed to encode log data: $error', level: 1000);
    }
  }
}
