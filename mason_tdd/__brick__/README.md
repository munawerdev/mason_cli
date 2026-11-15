# Flutter app scaffold

This project was generated with the `mason_tdd` brick. It provides a starting structure for a Flutter app with Bloc/Cubit, GetIt dependency injection, GoRouter navigation, networking, and shared UI utilities.

## Generated with

- Flutter: {{flutter_version}}
- Dart: {{dart_version}}
- Java: {{java_version}}

## Project structure

```text
lib/
├── config/       # Navigation, API responses, and theme
├── core/         # Shared widgets, services, constants, and utilities
├── data/         # Models, data sources, and repository implementations
├── domain/       # Repository interfaces, use cases, and failures
├── features/     # App features, including auth and splash
├── injection_container.dart
└── main.dart
```

## Next steps

1. Review the generated code and update the app configuration for your project.
2. Set the API base URL in `.env` and implement the endpoints you need.
3. Run the app with `flutter run`.
4. Generate additional feature modules with the `mason_tdd_folder` brick.

The feature brick can update the scaffold's GoRouter routes and GetIt setup when run from the project root.
