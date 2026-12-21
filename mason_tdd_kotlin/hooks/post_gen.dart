import 'dart:io';
import 'package:mason/mason.dart';

void run(HookContext context) {
  initializeGit(context);
  ensureAgentGuide();
  configureGradle(context);
  configureNavigation3(context);
  final pkg = context.vars['package_name'] as String;
  final manifest = File('app/src/main/AndroidManifest.xml');
  if (!manifest.existsSync()) {
    context.logger.warn('Manifest missing. Set android:name to $pkg.MasonApplication manually.');
    return;
  }
  if (context.vars['has_api'] == true) addInternetPermission(manifest);
  final content = manifest.readAsStringSync();
  final application = RegExp(r'<application\b[^>]*>', dotAll: true).firstMatch(content);
  if (application == null) {
    context.logger.warn('Application element missing. Register MasonApplication manually.');
    return;
  }
  final tag = application.group(0)!;
  if (RegExp(r'android:name\s*=').hasMatch(tag)) {
    if (!tag.contains('MasonApplication')) {
      context.logger.warn('Existing application retained. Configure Hilt on your Application class.');
    }
    return;
  }
  final updated = tag.replaceFirst('<application', '<application\n        android:name="$pkg.MasonApplication"');
  manifest.writeAsStringSync(content.replaceRange(application.start, application.end, updated));
}

// Initialize only when the Android project is outside an existing worktree.
void initializeGit(HookContext context) {
  if (!File('app/build.gradle.kts').existsSync() &&
      !File('app/build.gradle').existsSync()) return;
  if (Directory('.git').existsSync() || File('.git').existsSync()) return;
  try {
    final existing = Process.runSync('git', ['rev-parse', '--is-inside-work-tree']);
    if (existing.exitCode == 0 && existing.stdout.toString().trim() == 'true') {
      context.logger.info('Git worktree already exists.');
      return;
    }
    final result = Process.runSync('git', ['init']);
    if (result.exitCode != 0) {
      context.logger.warn('Git initialization failed: ${result.stderr}');
      return;
    }
    context.logger.info('Initialized Git repository.');
    final ignore = File('.gitignore');
    if (!ignore.existsSync()) {
      ignore.writeAsStringSync('''.gradle/
.idea/
**/build/
*.iml
local.properties
''');
    }
  } on ProcessException catch (error) {
    context.logger.warn('Git initialization unavailable: $error');
  }
}

// Add the libraries required by the generated Navigation 3 host.
void configureNavigation3(HookContext context) {
  final app = File('app/build.gradle.kts');
  if (!app.existsSync()) {
    context.logger.warn('Add Navigation 3 and its ViewModel integration to the app module manually.');
    return;
  }
  var content = app.readAsStringSync();
  final plugins = RegExp(r'plugins\s*\{([^}]*)\}', dotAll: true).firstMatch(content);
  final dependencies = RegExp(r'dependencies\s*\{').firstMatch(content);
  if (plugins == null || dependencies == null) {
    context.logger.warn('Add Navigation 3 dependencies to the app module manually.');
    return;
  }
  if (!plugins.group(1)!.toLowerCase().contains('serialization')) {
    final catalog = File('gradle/libs.versions.toml');
    final kotlin = catalog.existsSync()
        ? RegExp(r'^kotlin\s*=\s*"([^"]+)"', multiLine: true)
            .firstMatch(catalog.readAsStringSync())?.group(1)
        : null;
    if (kotlin == null) {
      context.logger.warn('Configure the Kotlin serialization plugin before building Navigation 3.');
    } else {
      content = content.replaceFirst(plugins.group(0)!,
          'plugins {\n    id("org.jetbrains.kotlin.plugin.serialization") version "$kotlin"\n${plugins.group(1)!}}');
    }
  }
  final libraries = <String, String>{
    'androidx.navigation3:navigation3-runtime': '1.2.2',
    'androidx.navigation3:navigation3-ui': '1.2.2',
    'androidx.lifecycle:lifecycle-viewmodel-navigation3': '2.11.1',
    'androidx.hilt:hilt-lifecycle-viewmodel-compose': '1.3.0',
  };
  final additions = libraries.entries
      .where((entry) => !content.contains(entry.key))
      .map((entry) => '    implementation("${entry.key}:${entry.value}")')
      .join('\n');
  if (additions.isNotEmpty) {
    content = content.replaceFirst(RegExp(r'dependencies\s*\{'), 'dependencies {\n$additions');
  }
  app.writeAsStringSync(content);
}

// Preserve project instructions when the brick is applied to an existing app.
void ensureAgentGuide() {
  final guide = File('AGENTS.md');
  const heading = '## Android CLI workflow';
  final existing = guide.existsSync() ? guide.readAsStringSync() : '';
  const instructions = '''## Android CLI workflow

- Use the `android-cli` skill for Compose previews, Android device workflows, and official Android documentation.
- For Compose UI changes, use `android preview list` to discover previews and `android preview render --fqn <qualified-name>` to render them without a device. Review the rendered image visually.
- Use `android emulator list` and `android emulator start <avd-name>` when an emulator is needed. Use `android run :app` to build and launch the app on a connected device.
- Use `android layout --pretty` to inspect visible controls and `android screen capture -o <path>.png` to review the screen. Select a device with `--device=<serial>` when multiple devices are connected.
- Review screenshots visually after capture. Check that text fields are focused before entering text.
- Use `android docs search "<topic>"` for official Android guidance. Use the Gradle wrapper for project builds and unit tests when appropriate.
- If Android CLI is unavailable, continue with the project's Gradle and Android tooling and report the limitation if device inspection was needed.
''';
  const navigationHeading = '## Navigation 3';
  const navigation = '''## Navigation 3

- Use the `navigation-3` skill when changing navigation.
- Define serializable `NavKey` destinations in their feature folders and register entries in `presentation/AppRoot.kt`.
- Use `LocalAppNavigator` for navigation from composable event callbacks. Keep ViewModels scoped to navigation entries.
''';
  var content = existing.isEmpty ? '# Agent guide for this Android app' : existing.trimRight();
  if (!content.contains(heading)) content = '$content\n\n$instructions';
  if (!content.contains(navigationHeading)) content = '$content\n\n$navigation';
  if (content != existing) guide.writeAsStringSync(content);
}

// Configure the standard Kotlin DSL app generated by Android Studio.
void configureGradle(HookContext context) {
  final app = File('app/build.gradle.kts');
  final catalog = File('gradle/libs.versions.toml');
  if (!app.existsSync() || !catalog.existsSync()) {
    context.logger.warn('Gradle setup skipped. See the Kotlin brick README for dependencies.');
    return;
  }
  var content = app.readAsStringSync();
  // Pin the stable Material 3 release used by the expressive theme.
  if (content.contains('dependencies {') && content.contains('compose') &&
      !content.contains('strictly("1.5.0")')) {
    content = content.replaceFirst('dependencies {',
        'dependencies {\n'
        '    implementation("androidx.compose.material3:material3") {\n'
        '        version { strictly("1.5.0") }\n'
        '    }\n');
    app.writeAsStringSync(content);
  }
  final root = File('build.gradle.kts');
  if (content.contains('hilt') || (root.existsSync() && root.readAsStringSync().contains('hilt'))) {
    context.logger.info('Existing Hilt configuration retained. Check the README for required dependencies.');
    return;
  }
  if (content.contains('serialization') || content.contains('ksp')) {
    context.logger.warn('Partial Gradle setup detected. Configure remaining dependencies manually.');
    return;
  }
  if (!content.contains('plugins {') ||
      !content.contains('dependencies {') ||
      !content.contains('compose')) {
    context.logger.warn('Unrecognized Gradle layout. Configure dependencies manually.');
    return;
  }
  final kotlin = RegExp(r'^kotlin\s*=\s*"([^"]+)"', multiLine: true)
      .firstMatch(catalog.readAsStringSync())?.group(1);
  if (kotlin == null) {
    context.logger.warn('Kotlin version not found in the catalog. Configure Gradle manually.');
    return;
  }
  final plugins = '''
    id("org.jetbrains.kotlin.plugin.serialization") version "$kotlin"
    id("com.google.dagger.hilt.android") version "2.61"
    id("com.google.devtools.ksp") version "2.3.15"''';
  final dependencies = '''
    implementation("com.google.dagger:hilt-android:2.61")
    ksp("com.google.dagger:hilt-android-compiler:2.61")
    ksp("org.jetbrains.kotlin:kotlin-metadata-jvm:$kotlin")
    implementation("androidx.lifecycle:lifecycle-viewmodel-compose:2.11.1")
    implementation("androidx.lifecycle:lifecycle-runtime-compose:2.11.1")
    implementation("org.jetbrains.kotlinx:kotlinx-serialization-json:1.13.0")
    implementation("io.arrow-kt:arrow-core:2.4.0")
    implementation("com.squareup.okhttp3:okhttp:5.5.1")
''';
  content = content.replaceFirst('plugins {', 'plugins {$plugins');
  content = content.replaceFirst('dependencies {', 'dependencies {\n$dependencies');
  content = content.replaceAll('JavaVersion.VERSION_11', 'JavaVersion.VERSION_17');
  if (content.contains('version = release(37)\n')) {
    content = content.replaceFirst('version = release(37)\n',
        'version = release(37) {\n            minorApiLevel = 1\n        }\n');
  }
  app.writeAsStringSync(content);
  context.logger.info('Configured app Gradle dependencies. Sync Gradle and install the requested SDK if needed.');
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
