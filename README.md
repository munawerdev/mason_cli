# Mason Architecture Bricks

This repository contains Mason bricks for Flutter and Kotlin Jetpack Compose projects.

- [`mason_tdd`](mason_tdd/README.md) creates a Flutter app scaffold with Clean Architecture layers, navigation, dependency injection, and shared services.
- [`mason_tdd_folder`](mason_tdd_folder/README.md) creates a feature module for use with the scaffold.

For Android projects:

- [`mason_tdd_kotlin`](mason_tdd_kotlin/README.md) adds a Compose architecture scaffold.
- [`mason_tdd_kotlin_folder`](mason_tdd_kotlin_folder/README.md) adds a feature to the scaffold.

## Kotlin Jetpack Compose

Install the local bricks from this repository.

```sh
mason add --global mason_tdd_kotlin --path ./mason_tdd_kotlin
mason add --global mason_tdd_kotlin_folder --path ./mason_tdd_kotlin_folder
```

From a configured Android project root, run the scaffold and then add features.

```sh
mason make mason_tdd_kotlin --name Hello --api get --package auto
mason make mason_tdd_kotlin_folder --name userProfile --api get --package auto
```

See the Kotlin brick README for Gradle prerequisites and integration notes.

## Flutter requirements

- Flutter SDK
- Dart SDK
- Mason CLI

Install Mason if needed:

```sh
dart pub global activate mason_cli
```

## Install the Flutter bricks

From BrickHub:

```sh
mason add --global mason_tdd
mason add --global mason_tdd_folder
```

Or, from a clone of this repository:

```sh
mason add --global mason_tdd --path ./mason_tdd
mason add --global mason_tdd_folder --path ./mason_tdd_folder
```

## Generate Flutter code

Run the app brick in the directory of an existing Flutter project:

```sh
mason make mason_tdd
```

Then, from that project, generate a feature:

```sh
mason make mason_tdd_folder --name userProfile --dio get
```

The `dio` option can be `get`, `post`, or `none`. The folder brick adds the generated feature to the scaffold's navigation and dependency injection setup when those files are present.

See each brick's README for its variables and generated files.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE).

## Tests

Run the Kotlin brick generation smoke test with Mason and Dart available on PATH.

```sh
python3 -m unittest discover -s tests -v
```

Set `COMPOSE_TEST_OFFLINE=1` to resolve hook dependencies from the Dart cache offline. Set `MASON` to override the Mason command.
