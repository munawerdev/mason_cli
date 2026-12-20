# Agent guide for this Flutter app

## Android CLI workflow

- Use the `android-cli` skill when working with Android emulators, device inspection, or Android platform integration.
- For Flutter UI and Dart changes, use the Flutter toolchain. Use `flutter devices` to select a target and `flutter run -d <device-id>` for an interactive debug session. Press `r` for hot reload when supported.
- When Android device inspection is useful, use `android emulator list` and `android emulator start <avd-name>` to manage emulators. Use `android layout --pretty` to inspect visible elements and `android screen capture -o <path>.png` to review the screen. Select a device with `--device=<serial>` when multiple devices are connected.
- Review screenshots visually after capture. Use the layout tree to locate controls, and check focus before entering text.
- Use `android docs search "<topic>"` for official Android guidance when working on Android platform integration. Compose preview rendering applies to native Compose code; use Flutter tooling for Flutter widget previews and iteration.
- If Android CLI is unavailable, continue with Flutter tooling and report the limitation if device inspection was needed.

This file is part of the `mason_tdd` scaffold and is copied into the generated project's `lib/` directory. Use the project root as the base for paths below.

## Architecture map

```text
lib/
├── config/       app setup: navigation, API endpoints/responses, and theme
├── core/         shared UI, feedback, services, and utilities
├── data/         models, data sources, and concrete repository implementations
├── domain/       repository contracts, use cases, and typed failures
├── features/     vertical UI and state modules, grouped by feature
├── injection_container.dart  GetIt composition root
└── main.dart     application entry point
```

Use the layer that matches the responsibility:

- `lib/config/` owns app-wide setup: routes, the GoRouter and its observer belong in `navigation/`; API base URLs and endpoints belong in `network/`; response/loading state types belong in `response/`; and themes and design tokens belong in `theme/`.
- `lib/core/` owns reusable, cross-feature code. Put common presentation components in `widgets/` (image widgets in `widgets/image/`), snackbars and user feedback in `feedback/`, platform/app integrations in `services/`, reusable pagination state logic in `pagination/`, and code in the appropriately named `constants/`, `extensions/`, `logging/`, and `utils/` folders. Keep widgets and services out of `constants/`.
- `lib/features/<feature>/` owns behavior and UI specific to one user flow. Keep that feature's page, Cubit, state, initial parameters, and navigator together.
- `lib/data/` owns models, data sources, and concrete repository implementations. `lib/domain/` owns repository contracts, use cases, and typed failures.
- `lib/injection_container.dart` is the composition root. Register implementations against contracts there and keep Cubit factory arguments in sync with Cubit constructors.

Promote code to `core/` when it is genuinely reused across features. Keep feature-specific behavior in its feature and app setup in `config/`.

The intended dependency direction is presentation and feature code toward domain contracts, with data implementations behind those contracts. `lib/injection_container.dart` wires implementations to abstractions. The scaffold's examples are not perfectly uniform: some Cubits call a domain repository contract directly, while login also uses domain use cases. Follow the closest existing flow and avoid broad architectural rewrites for a small feature change. Put reusable business operations in a use case when that improves separation or reuse.

## Feature module pattern

Keep each feature's files together in `lib/features/<feature>/`:

- `<feature>_page.dart` builds the UI and listens to Cubit state.
- `<feature>_cubit.dart` coordinates actions, dependencies, navigation, and state changes.
- `<feature>_state.dart` holds immutable presentation state and `copyWith` updates.
- `<feature>_initial_params.dart` carries the values required to open the feature.
- `<feature>_navigator.dart` provides feature-level navigation methods.

Pages receive their Cubit, and the current pages close it in `dispose`. Cubits are created by parameterized GetIt factories using the feature's initial params. Preserve this lifecycle and pass the initial params through navigation when adding a page.

For a feature that needs a network request, follow the existing pattern:

1. Add or update its response/request model under `lib/data/models/` and keep JSON conversion with that model.
2. Add the endpoint to `lib/config/network/app_url.dart`.
3. Call the appropriate `NetworkBaseApiService` method from the Cubit or a domain use case. It returns `Either<NetworkFailure, T>`; handle both branches and update loading/error/success state.
4. Use `ApiResponse<T>` for flows that follow the scaffold's GET response pattern. Keep request payloads, returned model types, and state types consistent.

Keep API and storage interfaces under `lib/domain/repositories/`; their implementations belong under `lib/data/repositories/`. Data sources are under `lib/data/datasources/`. Put domain operations in `lib/domain/usecases/` and expected failures in `lib/domain/failures/`.

## Cross-feature wiring

- Register shared services, repository implementations, use cases, feature navigators, and Cubit factories in `lib/injection_container.dart`. Keep constructor arguments and registrations in sync.
- Add route paths to `lib/config/navigation/app_routes.dart`, GoRouter entries to `lib/config/navigation/app_router.dart`, and navigation methods to the feature navigator. Router builders obtain the Cubit from GetIt and pass the route's initial params.
- Keep theme changes in `lib/config/theme/`; response/loading presentation conventions in `lib/config/response/`; reusable UI feedback in `lib/core/feedback/`; shared UI components in `lib/core/widgets/`; navigation observers in `lib/config/navigation/`.
- Keep shared logging in `lib/core/logging/app_print.dart`. Do not add direct application `print` calls.
- If a change adds a package, declare it in the generated app's `pubspec.yaml`.

## Working conventions

- Keep changes focused and preserve the existing folder and naming conventions.
- Follow nearby Dart formatting and import style. Prefer the existing `Either` failure handling, Cubit state, GoRouter, and GetIt patterns over introducing parallel mechanisms.
- When a feature change affects a route or dependency, update all corresponding wiring in the same change.
- Add or update tests for changed behavior when the project has a suitable test location or pattern.
- This file is included in generated apps. If changing the scaffold template, preserve valid Mason template syntax in neighboring files and ensure instructions here describe the code that the brick actually generates.

## Adding features with the feature brick

The companion `mason_tdd_folder` brick can generate the page, Cubit, state, initial params, navigator, and optional API model, then update GetIt and GoRouter wiring. Its `dio` option selects `get`, `post`, or `none`. Review the generated result against these conventions; the generated code is a starting point and still needs app-specific UI, endpoint behavior, and tests.
