package {{package_name}}.presentation.{{feature_slug}}

import androidx.navigation3.runtime.NavKey
import {{package_name}}.core.navigation.AppNavigator
import kotlinx.serialization.Serializable

@Serializable
data object {{class_name}}NavKey : NavKey

class {{class_name}}Navigator(private val navigator: AppNavigator) {
    fun open() = navigator.open({{class_name}}NavKey)
    fun goBack() = navigator.goBack()
    fun showMessage(message: String) = navigator.showMessage(message)
}
