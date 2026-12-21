# mason_tdd_kotlin_folder

Generates a Kotlin Jetpack Compose feature for an app scaffolded with [mason_tdd_kotlin](../mason_tdd_kotlin/README.md).

## Install and generate

From this repository, install the local brick.

```sh
mason add --global mason_tdd_kotlin_folder --path ./mason_tdd_kotlin_folder
```

From the Android project root, generate a feature.

```sh
mason make mason_tdd_kotlin_folder --name userProfile --api get --package auto
```

| Variable | Values | Default |
| --- | --- | --- |
| `name` | Feature name | `Hello` |
| `api` | `get`, `post`, `none` | `none` |
| `package` | Kotlin package or `auto` | `auto` |

Each feature has a page, route composable, Hilt ViewModel, state, navigator, initial parameters, and a local state test. GET and POST also generate a serializable model. Their ViewModels call `NetworkBaseApiService` directly. Feature repositories and use cases are omitted. The hook registers the route in `presentation/AppRoot.kt` and adds an endpoint to `core/utils/AppUrl.kt` for API features. Missing registration files or markers produce a warning for manual integration.

The generated endpoint, model, and POST body are examples. Adapt them to your API. Use a new feature name to avoid file conflicts. The brick expects the shared types and Hilt configuration from the app scaffold. Existing apps with a different navigation or networking implementation need manual integration.

## Navigation 3

Each feature generates a serializable `NavKey`. The hook registers its entry in the scaffold's `NavDisplay`. To open a feature from a composable, read `LocalAppNavigator.current` and call `open(UserProfileNavKey)` from a click callback. Feature navigators also expose `open()`, `goBack()`, and `showMessage()` using the app navigator.

For apps generated with the older string route host, migrate `AppRoot`, `AppNavigator`, and the Gradle dependencies to Navigation 3 before generating additional features.

MIT licensed. See [LICENSE](LICENSE).

## Material 3 Expressive

Generated pages use stable `ButtonDefaults.shapes()` for shape-morphing buttons and inherit the scaffold's `MaterialExpressiveTheme`. Use Material 3 1.5.0 or later stable with these APIs. The scaffold pins 1.5.0 in standard Kotlin DSL apps.
