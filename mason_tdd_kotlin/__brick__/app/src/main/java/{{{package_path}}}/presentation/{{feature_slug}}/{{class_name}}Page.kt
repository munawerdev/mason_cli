package {{package_name}}.presentation.{{feature_slug}}

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.runtime.getValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.hilt.lifecycle.viewmodel.compose.hiltViewModel
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import {{package_name}}.core.navigation.LocalAppNavigator
{{#has_api}}import {{package_name}}.config.response.ApiResponse
{{/has_api}}{{#is_post}}import {{package_name}}.data.models.{{class_name}}Model
{{/is_post}}
@Composable
fun {{class_name}}Route(viewModel: {{class_name}}ViewModel = hiltViewModel()) {
    val appNavigator = LocalAppNavigator.current
    val navigator = remember(appNavigator) { {{class_name}}Navigator(appNavigator) }
    val state by viewModel.state.collectAsStateWithLifecycle()
    {{class_name}}Page(
        state = state,
        onBack = navigator::goBack,
{{#is_get}}        onAction = viewModel::load,
{{/is_get}}{{#is_post}}        onAction = { viewModel.submit({{class_name}}Model()) },
{{/is_post}}    )
}

@Composable
fun {{class_name}}Page(
    state: {{class_name}}State,
    onBack: () -> Unit,
{{#has_api}}    onAction: () -> Unit,
{{/has_api}}    modifier: Modifier = Modifier,
) {
    Column(
        modifier = modifier.fillMaxSize().padding(16.dp),
        verticalArrangement = Arrangement.spacedBy(12.dp),
    ) {
        Text(state.title, style = MaterialTheme.typography.headlineMedium)
{{#has_api}}        when (val response = state.response) {
            ApiResponse.Initial -> Unit
            ApiResponse.Loading -> CircularProgressIndicator()
            is ApiResponse.Completed -> Text(response.data.toString())
            is ApiResponse.Error -> Text(response.error.message)
        }
        Button(onClick = onAction, shapes = ButtonDefaults.shapes()) { Text("{{#is_get}}Reload{{/is_get}}{{#is_post}}Submit{{/is_post}}") }
{{/has_api}}        Button(onClick = onBack, shapes = ButtonDefaults.shapes()) { Text("Back") }
    }
}
