package {{package_name}}.presentation.{{feature_slug}}

import {{package_name}}.core.navigation.AppNavigator
import javax.inject.Inject

class {{class_name}}Navigator @Inject constructor(private val navigator: AppNavigator) {
    fun open() = navigator.open(ROUTE)
    fun goBack() = navigator.goBack()
    fun showMessage(message: String) = navigator.showMessage(message)

    companion object {
        const val ROUTE = "{{feature_slug}}"
    }
}
