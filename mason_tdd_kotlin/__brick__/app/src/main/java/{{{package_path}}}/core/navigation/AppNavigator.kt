package {{package_name}}.core.navigation

import kotlinx.coroutines.flow.MutableSharedFlow
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.asSharedFlow
import kotlinx.coroutines.flow.asStateFlow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class AppNavigator @Inject constructor() {
    private val _routes = MutableStateFlow(listOf("{{feature_slug}}"))
    val routes = _routes.asStateFlow()
    private val _messages = MutableSharedFlow<String>(extraBufferCapacity = 1)
    val messages = _messages.asSharedFlow()

    fun open(route: String) {
        if (_routes.value.last() != route) _routes.value = _routes.value + route
    }

    fun goBack() {
        if (_routes.value.size > 1) _routes.value = _routes.value.dropLast(1)
    }

    fun showMessage(message: String) { _messages.tryEmit(message) }
}
