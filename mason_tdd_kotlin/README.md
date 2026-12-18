# mason_tdd_kotlin

Adds a Kotlin and Jetpack Compose architecture scaffold to an existing single-module Android app. The layout follows the conventions in AppJetpackCompose and the layered structure of mason_tdd.

## Requirements

- Mason CLI and Dart SDK
- An Android Compose project with an `app` module and a Kotlin version in `gradle/libs.versions.toml`
- A version catalog or equivalent Gradle dependencies for Compose Material 3, Activity Compose, Lifecycle ViewModel and Runtime Compose, Hilt Android and its compiler, Hilt Navigation Compose, Kotlin coroutines, Kotlin serialization JSON, Arrow Core, OkHttp, and JUnit 4 for local tests

The app's `app/build.gradle.kts` or `app/build.gradle` should declare a literal `namespace` for automatic package detection. Use `--package` when the namespace is provided indirectly.

## Install and generate

From this repository, install the local brick.

```sh
mason add --global mason_tdd_kotlin --path ./mason_tdd_kotlin
```

From the Android project root, generate the scaffold.

```sh
mason make mason_tdd_kotlin --name Hello --api get --package auto
```

| Variable | Values | Default |
| --- | --- | --- |
| `name` | Feature name | `Hello` |
| `api` | `get`, `post`, `none` | `none` |
| `package` | Kotlin package or `auto` | `auto` |

The scaffold generates the first feature and its route, a Compose root and Material 3 Expressive theme, Hilt modules, navigation, response types, networking, and a local state test. Source files go under `app/src/main/java/<package>/` and tests under `app/src/test/java/<package>/`.

## Project setup

The brick generates `MainActivity.kt` and `MasonApplication.kt`. The post-generation hook adds the application class to the manifest when no application class is already declared. Ensure the launcher activity points to the generated `MainActivity`. Existing application declarations are preserved and require manual integration with Hilt.

Run the scaffold in a fresh app or review file conflicts carefully. Projects that already have Hilt application classes, modules, or similarly named types need a manual merge. In particular, retain only one Hilt application and one binding for each shared dependency. The brick configures a standard Kotlin DSL Compose app when Hilt is absent. Review the changes and sync Gradle. Existing or partial Hilt setups are preserved and may require manual configuration.

For API examples, set `AppUrl.BASE_URL` to your server's base URL with a trailing slash and update the generated endpoint and model. Android network requests require the INTERNET manifest permission. The generated URL and model are placeholders. Run `./gradlew :app:testDebugUnitTest :app:assembleDebug` after configuring dependencies.

## Automatic Gradle setup

For a standard Android Studio Compose app with `app/build.gradle.kts` and a `kotlin` version in the catalog, the scaffold adds Hilt, KSP, serialization, and the libraries used by the generated code. It pins Material 3 to stable 1.5.0, adjusts Java 11 to 17, and updates compile SDK 37.0 to 37.1. Install Android SDK 37.1 if your Compose dependencies require it.

The versions were verified with the AppJetpackCompose configuration. Projects with other Kotlin or Android Gradle Plugin versions may need compatible dependency versions. Existing Hilt setups and unfamiliar Gradle layouts are left for manual configuration.

## Gradle dependencies

AppJetpackCompose already uses a version catalog with the following aliases. In a similarly configured project, the app module can use these entries.

```kotlin
plugins {
    alias(libs.plugins.android.application)
    alias(libs.plugins.kotlinCompose)
    alias(libs.plugins.kotlinSerialization)
    alias(libs.plugins.hilt.android)
    alias(libs.plugins.ksp)
}

dependencies {
    implementation(platform(libs.androidx.compose.bom))
    implementation(libs.androidx.activity.compose)
    implementation(libs.androidx.compose.ui)
    implementation("androidx.compose.material3:material3") {
        version { strictly("1.5.0") }
    }
    implementation(libs.androidx.lifecycle.viewmodel.compose)
    implementation(libs.androidx.lifecycle.runtime.compose)
    implementation(libs.hilt.android)
    implementation(libs.androidx.hilt.navigation.compose)
    implementation(libs.kotlinx.serialization.json)
    implementation(libs.arrow.core)
    implementation(libs.okhttp)
    ksp(libs.hilt.compiler)
    testImplementation(libs.junit)
}
```

Keep the project's existing compatible plugin and dependency versions. The scaffold uses OkHttp for its shared network implementation and Hilt for dependency injection. The existing AppJetpackCompose network and application modules need to be merged if retained.

The generated theme uses `MaterialExpressiveTheme`, `MotionScheme.expressive()`, and expressive light colors without experimental opt-ins. See the [Material 3 release notes](https://developer.android.com/jetpack/androidx/releases/compose-material3).

## Layout

- `config/response` and `config/theme` contain UI response states and Compose theming.
- `core/navigation` and `core/utils` contain the route stack and endpoint constants.
- `data/models` contains serializable models. `data/repositories/network` contains the shared network implementation.
- `domain/failures` and `domain/repositories/network` contain failure types and the network service contract.
- `presentation/<feature>` contains the page, route composable, ViewModel, state, navigator, and initial parameters.
- `AppModule.kt` provides shared Hilt dependencies.

Generated GET and POST ViewModels call `NetworkBaseApiService` directly. Feature repositories and use cases are not generated. Add authentication-specific use cases separately when needed.

Use [mason_tdd_kotlin_folder](../mason_tdd_kotlin_folder/README.md) to add features to the scaffold. The generated navigation uses an in-memory route stack and activity-scoped Hilt ViewModels. Extend it for argument passing or per-entry ViewModel scopes when needed.

MIT licensed. See [LICENSE](LICENSE).

## Material 3 Expressive

Generated pages use stable `ButtonDefaults.shapes()` for shape-morphing buttons and inherit the scaffold's `MaterialExpressiveTheme`. Use Material 3 1.5.0 or later stable with these APIs. The scaffold pins 1.5.0 in standard Kotlin DSL apps.
