# Flutter app scaffold

This project was generated with the `mason_tdd` brick. It provides a starting structure for a Flutter app with Bloc/Cubit, GetIt dependency injection, GoRouter navigation, networking, and shared UI utilities.

## Generated with

- Flutter: {{flutter_version}}
- Dart: {{dart_version}}
- Java: {{java_version}}

## Project structure

```text
lib/
├── config/       # App configuration
├── core/         # Shared app capabilities, organized by responsibility
├── data/         # Models, data sources, and repository implementations
├── domain/       # Repository interfaces, use cases, and failures
├── features/     # App features, including auth and splash
├── injection_container.dart
└── main.dart
```

## What belongs in each layer

- `config/` holds app-wide setup. Put route definitions and the router observer in `navigation/`, API base URLs and endpoints in `network/`, response/loading state types in `response/`, and visual tokens and themes in `theme/`.
- `core/` holds reusable code shared across features. Use `widgets/` for common UI (`widgets/image/` for image presentation), `feedback/` for snackbars, `services/` for platform or app integrations, `pagination/` for reusable pagination state logic, and the matching `constants/`, `extensions/`, `logging/`, and `utils/` folders for their named responsibilities.
- `features/` groups each user flow vertically: its page, Cubit, state, initial parameters, and navigator live together.
- `data/` contains models, data sources, and concrete repository implementations. `domain/` contains repository contracts, use cases, and typed failures.
- `injection_container.dart` is the composition root: it connects implementations to contracts and creates feature Cubits.

Keep feature-specific behavior inside its feature. Promote code to `core/` only when it is genuinely reused across features; keep app setup in `config/`.

## JSON code generation

Models use `json_serializable` to generate `fromJson` and `toJson` code in
the companion `.g.dart` file. Run the commands from the project root.

For a single build, run

```sh
dart run build_runner build --delete-conflicting-outputs
```

During development, run watch mode to regenerate files when models change
and are saved.

```sh
dart run build_runner watch --delete-conflicting-outputs
```

Leave the watch command running in a terminal. Press `Ctrl+C` to stop it.

### Generate models from JSON

Use [Quicktype](https://app.quicktype.io) to turn a sample JSON response into
Dart model classes. Select Dart, review the generated types and nullability,
then adapt the classes to use `@JsonSerializable()` and the matching
`part` and serialization methods. Run build_runner to generate the `.g.dart`
files.

## Next steps

1. Review the generated code and update the app configuration for your project.
2. Set the API base URL and endpoints in `lib/config/network/app_url.dart`; wire environment variables there if your app needs them.
3. Run the app with `flutter run`.
4. Generate additional feature modules with the `mason_tdd_folder` brick.

The feature brick can update the scaffold's GoRouter routes and GetIt setup when run from the project root.
