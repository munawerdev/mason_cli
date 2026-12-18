# mason_tdd_folder

`mason_tdd_folder` generates a feature module for a Flutter app. It is designed to work with the scaffold created by [`mason_tdd`](../mason_tdd/README.md).

## Requirements

- Flutter SDK and Dart SDK
- Mason CLI
- A Flutter project with the `mason_tdd` scaffold, opened at its root

## Install

From BrickHub:

```sh
mason add --global mason_tdd_folder
```

Or from this repository:

```sh
mason add --global mason_tdd_folder --path ./mason_tdd_folder
```

## Generate a feature

Run from the root of your scaffolded Flutter project:

```sh
mason make mason_tdd_folder --name userProfile --dio get
```

| Variable | Values | Default | Purpose |
| --- | --- | --- | --- |
| `name` | Any feature name | `Dash` | Names the feature, page, Cubit, and related files. |
| `dio` | `get`, `post`, `none` | Prompted | Selects a GET example, POST example, or no API example. |

## Generated files

The feature is placed in `lib/features/<feature_name>/` and includes a page, Cubit, state, navigator, and initial parameters. For `get` or `post`, a model is also generated in `lib/data/models/`.

The post-generation hook also attempts to register the feature in `lib/injection_container.dart`, `lib/config/navigation/app_routes.dart`, and `lib/config/navigation/app_router.dart`. It adds an `AppUrl` entry for GET and POST features. These updates are skipped with a warning if the expected scaffold files are missing.

The generated page and API code are starter examples; adapt them to your app and add tests as needed.

## License

MIT. See [LICENSE](LICENSE).

## Material 3 Expressive

The Flutter scaffold uses the official `material_ui` package (1.14.0 or compatible) and Flutter 3.47 or later. The scaffold hook adds the package when it is missing. If your project already declares it, ensure the version is compatible.

The light and dark themes opt supported buttons into `StyleVariant.material3Expressive`, use an expressive seed color scheme, and provide the 2025 typography scale. Generated feature pages use emphasized title typography and inherit the scaffold's component themes.

Flutter exposes Expressive through component-level variants. The package describes the variant as under development, so its appearance can evolve across releases.
