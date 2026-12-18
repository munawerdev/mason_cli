package {{package_name}}.presentation

import androidx.activity.compose.BackHandler
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Scaffold
import androidx.compose.material3.SnackbarHost
import androidx.compose.material3.SnackbarHostState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.key
import androidx.compose.runtime.remember
import androidx.hilt.navigation.compose.hiltViewModel
import androidx.lifecycle.ViewModel
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import dagger.hilt.android.lifecycle.HiltViewModel
import {{package_name}}.core.navigation.AppNavigator
import {{package_name}}.presentation.{{feature_slug}}.{{class_name}}Route
import javax.inject.Inject
import kotlinx.coroutines.flow.collect

@HiltViewModel
class RootViewModel @Inject constructor(val navigator: AppNavigator) : ViewModel()

@Composable
fun AppRoot(viewModel: RootViewModel = hiltViewModel()) {
    val routes by viewModel.navigator.routes.collectAsStateWithLifecycle()
    BackHandler(enabled = routes.size > 1) { viewModel.navigator.goBack() }
    val snackbar = remember { SnackbarHostState() }
    LaunchedEffect(viewModel) {
        viewModel.navigator.messages.collect { snackbar.showSnackbar(it) }
    }
    Scaffold(snackbarHost = { SnackbarHost(snackbar) }) { padding ->
        androidx.compose.foundation.layout.Box(
            modifier = androidx.compose.ui.Modifier.padding(padding),
        ) {
            key(routes.last()) {
                when (routes.last()) {
                    "{{feature_slug}}" -> {{class_name}}Route()
                    // mason: routes
                    else -> Unit
                }
            }
        }
    }
}
