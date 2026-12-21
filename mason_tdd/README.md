# mason_tdd

`mason_tdd` is a Mason brick that adds a Flutter app scaffold to an existing Flutter project. It includes Clean Architecture folders, Bloc/Cubit state management, GetIt dependency injection, GoRouter navigation, networking, theming, and shared UI and service utilities.

## Requirements

- Flutter SDK and Dart SDK
- Mason CLI
- An existing Flutter project (run this brick from its root)

Install Mason if needed:

```sh
dart pub global activate mason_cli
```

## Install

From BrickHub:

```sh
mason add --global mason_tdd
```

Or install from this repository:

```sh
mason add --global mason_tdd --path ./mason_tdd
```

## Generate

From the root of your Flutter project, run:

```sh
mason make mason_tdd
```

The brick asks for the feature name and API method. You can also provide them directly:

```sh
mason make mason_tdd --name Dashboard --dio none
```

| Variable | Values | Default | Purpose |
| --- | --- | --- | --- |
| `name` | Any feature name | `Dash` | Names the generated starter feature and related files. |
| `dio` | `get`, `post`, `none` | Prompted | Selects the API example generated for the feature. |

After generation, the hook adds the required packages, runs `flutter pub get`, creates a `.env` file if needed, and adds Android Internet permission when the Android manifest is present. Review the generated project and fill in your API configuration before running it.

## JSON serialization

The scaffold adds `json_annotation` as a dependency, and
`build_runner` and `json_serializable` as development dependencies. Models use
`@JsonSerializable()`, `fromJson`, and `toJson`.

After editing model fields, regenerate the companion `.g.dart` files:

```sh
dart run build_runner build --delete-conflicting-outputs
```

To regenerate automatically as you save changes, run

```sh
dart run build_runner watch --delete-conflicting-outputs
```

Run either command from the Flutter project root. Press `Ctrl+C` to stop
watch mode.

For a starting point from sample JSON, use [Quicktype](https://app.quicktype.io)
and select Dart. Adapt the generated classes to the scaffold's
`@JsonSerializable()` pattern, then run build_runner.

## What it generates

The scaffold organizes code under `lib/`:

- `config/` — navigation, API endpoint/response types, and theme
- `core/` — shared widgets, feedback, navigation helpers, services, extensions, and utilities
- `data/` — models, data sources, and repository implementations
- `domain/` — repository interfaces, use cases, and failures
- `features/` — starter feature modules such as authentication and splash
- `injection_container.dart` — GetIt registrations

To add another feature to this scaffold, use [`mason_tdd_folder`](../mason_tdd_folder/README.md).

## License

MIT. See [LICENSE](LICENSE).

## Material 3 Expressive

The Flutter scaffold uses the official `material_ui` package (1.14.0 or compatible) and Flutter 3.47 or later. The scaffold hook adds the package when it is missing. If your project already declares it, ensure the version is compatible.

The light and dark themes opt supported buttons into `StyleVariant.material3Expressive`, use an expressive seed color scheme, and provide the 2025 typography scale. Generated feature pages use emphasized title typography and inherit the scaffold's component themes.

Flutter exposes Expressive through component-level variants. The package describes the variant as under development, so its appearance can evolve across releases.
