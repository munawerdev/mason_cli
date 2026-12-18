import 'dart:io';
import 'package:mason/mason.dart';

void run(HookContext context) {
  final raw = (context.vars['name'] as String? ?? '').trim();
  final words = raw
      .replaceAllMapped(RegExp(r'([A-Z]+)([A-Z][a-z])'),
          (m) => '${m[1]} ${m[2]}')
      .replaceAllMapped(RegExp(r'([a-z0-9])([A-Z])'),
          (m) => '${m[1]} ${m[2]}')
      .split(RegExp(r'[\s_-]+'))
      .where((word) => word.isNotEmpty)
      .map((word) => word.toLowerCase()).toList();
  if (words.isEmpty || words.any((w) => !RegExp(r'^[a-z][a-z0-9]*$').hasMatch(w))) {
    throw ArgumentError('Use a feature name made of words starting with letters.');
  }
  var pkg = (context.vars['package'] as String? ?? '').trim();
  if (pkg.isEmpty || pkg == 'auto') {
    for (final path in ['app/build.gradle.kts', 'app/build.gradle']) {
      final file = File(path);
      if (!file.existsSync()) continue;
      final match = RegExp(r'''\bnamespace\s*(?:=\s*)?["']([^"']+)["']''')
          .firstMatch(file.readAsStringSync());
      if (match != null) {
        pkg = match.group(1)!;
        break;
      }
    }
  }
  if (!RegExp(r'^[a-z][a-z0-9_]*(\.[a-z][a-z0-9_]*)+$').hasMatch(pkg)) {
    throw ArgumentError('Set --package to the Kotlin package or run from an Android project with an app namespace.');
  }
  final slug = words.join('_');
  final className = words.map((w) => '${w[0].toUpperCase()}${w.substring(1)}').join();
  const keywords = {
    'as', 'break', 'class', 'continue', 'do', 'else', 'false', 'for',
    'fun', 'if', 'in', 'interface', 'is', 'null', 'object', 'package',
    'return', 'super', 'this', 'throw', 'true', 'try', 'typealias',
    'typeof', 'val', 'var', 'when', 'while',
  };
  if (keywords.contains(slug) || pkg.split('.').any(keywords.contains)) {
    throw ArgumentError('The feature and package must not use Kotlin keywords.');
  }
  final api = context.vars['api'];
  context.vars = {
    ...context.vars,
    'package_name': pkg,
    'package_path': pkg.replaceAll('.', '/'),
    'class_name': className,
    'feature_slug': slug,
    'constant_name': slug.toUpperCase(),
    'is_get': api == 'get',
    'is_post': api == 'post',
    'has_api': api == 'get' || api == 'post',
    'is_none': api == 'none',
  };
}
