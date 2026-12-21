package {{package_name}}.presentation

import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Scaffold
import androidx.compose.material3.SnackbarHost
import androidx.compose.material3.SnackbarHostState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.lifecycle.viewmodel.navigation3.rememberViewModelStoreNavEntryDecorator
import androidx.navigation3.runtime.entryProvider
import androidx.navigation3.runtime.rememberNavBackStack
import androidx.navigation3.runtime.rememberSaveableStateHolderNavEntryDecorator
import androidx.navigation3.ui.NavDisplay
import {{package_name}}.core.navigation.AppNavigator
import {{package_name}}.core.navigation.LocalAppNavigator
import {{package_name}}.presentation.{{feature_slug}}.{{class_name}}NavKey
import {{package_name}}.presentation.{{feature_slug}}.{{class_name}}Route
// mason: route imports

@Composable
fun AppRoot() {
    val backStack = rememberNavBackStack({{class_name}}NavKey)
    val navigator = remember(backStack) { AppNavigator(backStack) }
    val snackbar = remember { SnackbarHostState() }
    LaunchedEffect(navigator) {
        navigator.messages.collect { snackbar.showSnackbar(it) }
    }
    CompositionLocalProvider(LocalAppNavigator provides navigator) {
        Scaffold(snackbarHost = { SnackbarHost(snackbar) }) { padding ->
            NavDisplay(
                backStack = backStack,
                onBack = navigator::goBack,
                modifier = Modifier.padding(padding),
                entryDecorators = listOf(
                    rememberSaveableStateHolderNavEntryDecorator(),
                    rememberViewModelStoreNavEntryDecorator(),
                ),
                entryProvider = entryProvider {
                    entry<{{class_name}}NavKey> { {{class_name}}Route() }
                    // mason: routes
                },
            )
        }
    }
}
