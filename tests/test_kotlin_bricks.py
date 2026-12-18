"""Mason integration smoke test. Run with python3 -m unittest discover -s tests."""
import os
from pathlib import Path
import shlex
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]


class KotlinBricksTest(unittest.TestCase):
    def test_scaffold_and_features(self):
        mason = shlex.split(os.environ.get("MASON", "mason"))
        with tempfile.TemporaryDirectory() as temporary:
            work = Path(temporary)

            def run(*args, cwd=work):
                result = subprocess.run([*mason, *args], cwd=cwd,
                                        stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                        text=True)
                if result.returncode:
                    self.fail(result.stdout)

            (work / "mason.yaml").write_text("bricks:\n")
            for name in ("mason_tdd_kotlin", "mason_tdd_kotlin_folder"):
                copy = work / name
                shutil.copytree(ROOT / name, copy,
                                ignore=shutil.ignore_patterns(".dart_tool", "build", "pubspec.lock"))
                if os.environ.get("COMPOSE_TEST_OFFLINE"):
                    subprocess.run(["dart", "pub", "get", "--offline"],
                                   cwd=copy / "hooks", check=True, stdout=subprocess.DEVNULL)
                run("add", name, "--path", str(copy))

            app = work / "sample"
            (app / "app/src/main").mkdir(parents=True)
            (app / "app/build.gradle.kts").write_text(
                'plugins { alias(libs.plugins.kotlin.compose) }\n'
                'android { namespace = "com.example.sample" }\n'
                'dependencies { }\n')
            (app / "gradle").mkdir()
            (app / "gradle/libs.versions.toml").write_text('kotlin = "2.5.0"\n')
            (app / "app/src/main/AndroidManifest.xml").write_text(
                '<manifest xmlns:android="http://schemas.android.com/apk/res/android">'
                '<application /></manifest>')

            def make(brick, name, api):
                run("make", brick, "--name", name, "--api", api, "--package",
                    "auto", "--on-conflict", "overwrite", cwd=app)

            make("mason_tdd_kotlin", "Hello", "get")
            make("mason_tdd_kotlin_folder", "userProfile", "post")
            make("mason_tdd_kotlin_folder", "Dashboard", "none")
            make("mason_tdd_kotlin_folder", "ProductList", "get")
            make("mason_tdd_kotlin_folder", "ProductList", "get")

            src = app / "app/src/main/java/com/example/sample"
            self.assertTrue((src / "presentation/hello/HelloViewModel.kt").exists())
            self.assertTrue((src / "data/models/UserProfileModel.kt").exists())
            for feature, name in (("hello", "Hello"), ("product_list", "ProductList"), ("user_profile", "UserProfile")):
                vm = (src / f"presentation/{feature}/{name}ViewModel.kt").read_text()
                self.assertIn("NetworkBaseApiService", vm)
                self.assertNotIn("UseCase", vm)
                self.assertNotIn("Repository", vm)
                self.assertFalse((src / f"domain/usecases/{feature}/{name}UseCase.kt").exists())
                self.assertFalse((src / f"domain/repositories/{feature}/{name}Repository.kt").exists())
                self.assertFalse((src / f"data/repositories/{feature}/{name}RepositoryImpl.kt").exists())
            self.assertIn("network.get(", (src / "presentation/hello/HelloViewModel.kt").read_text())
            self.assertIn("network.post(", (src / "presentation/user_profile/UserProfileViewModel.kt").read_text())
            self.assertTrue((src / "presentation/dashboard/DashboardPage.kt").exists())
            for page in ("presentation/hello/HelloPage.kt", "presentation/user_profile/UserProfilePage.kt"):
                self.assertIn("shapes = ButtonDefaults.shapes()", (src / page).read_text())
            self.assertFalse((src / "data/models/DashboardModel.kt").exists())
            routes = (src / "presentation/AppRoot.kt").read_text()
            urls = (src / "core/utils/AppUrl.kt").read_text()
            self.assertEqual(routes.count('"product_list" ->'), 1)
            self.assertEqual(urls.count("const val PRODUCT_LIST ="), 1)
            manifest = (app / "app/src/main/AndroidManifest.xml").read_text()
            self.assertIn("MasonApplication", manifest)
            self.assertEqual(manifest.count("android.permission.INTERNET"), 1)
            gradle = (app / "app/build.gradle.kts").read_text()
            self.assertIn('strictly("1.5.0")', gradle)
            theme = (src / "config/theme/AppTheme.kt").read_text()
            self.assertIn("MaterialExpressiveTheme(", theme)
            self.assertIn("MotionScheme.expressive()", theme)
            self.assertNotIn("Experimental", theme)
            self.assertIn('id("com.google.dagger.hilt.android")', gradle)
            self.assertIn('ksp("com.google.dagger:hilt-android-compiler:2.61")', gradle)


if __name__ == "__main__":
    unittest.main()
