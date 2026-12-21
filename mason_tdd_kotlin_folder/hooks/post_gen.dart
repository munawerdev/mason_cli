import 'dart:io';
import 'package:mason/mason.dart';

void run(HookContext context) {
  final pkg = context.vars['package_name'] as String;
  final slug = context.vars['feature_slug'] as String;
  final name = context.vars['class_name'] as String;
  final constant = context.vars['constant_name'] as String;
  final api = context.vars['has_api'] == true;
  final root = 'app/src/main/java/${pkg.replaceAll('.', '/')}';

  void insertBefore(String path, String marker, String entry, String duplicate) {
    final file = File('$root/$path');
    if (!file.existsSync()) {
      context.logger.warn('$path missing. Register $name manually.');
      return;
    }
    final content = file.readAsStringSync();
    if (content.contains(duplicate)) return;
    if (!content.contains(marker)) {
      context.logger.warn('Marker missing in $path. Register $name manually.');
      return;
    }
    file.writeAsStringSync(content.replaceFirst(marker, '$entry\n$marker'));
  }

  final appRoot = File('$root/presentation/AppRoot.kt');
  if (!appRoot.existsSync() || !appRoot.readAsStringSync().contains('NavDisplay(')) {
    context.logger.warn('Navigation 3 AppRoot missing. Register ${name}NavKey and ${name}Route manually.');
  } else {
    insertBefore('presentation/AppRoot.kt', '                    // mason: routes',
        '                    entry<${pkg}.presentation.$slug.${name}NavKey> { ${pkg}.presentation.$slug.${name}Route() }',
        'entry<${pkg}.presentation.$slug.${name}NavKey>');
  }
  if (api) {
    addInternetPermission(File('app/src/main/AndroidManifest.xml'));
    insertBefore('core/utils/AppUrl.kt', '    // mason: endpoints',
        '    const val $constant = "$slug"', 'const val $constant =');
  }
}

void addInternetPermission(File manifest) {
  if (!manifest.existsSync()) return;
  final content = manifest.readAsStringSync();
  if (content.contains('android.permission.INTERNET')) return;
  final tag = RegExp(r'<manifest\b[^>]*>', dotAll: true).firstMatch(content);
  if (tag == null) return;
  manifest.writeAsStringSync(content.replaceRange(tag.end, tag.end,
      '\n    <uses-permission android:name="android.permission.INTERNET" />'));
}
