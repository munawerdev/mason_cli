package {{package_name}}.presentation.{{feature_slug}}

import androidx.lifecycle.ViewModel
{{#has_api}}import androidx.lifecycle.viewModelScope
import {{package_name}}.config.response.ApiResponse
import {{package_name}}.core.utils.AppUrl
import {{package_name}}.data.models.{{class_name}}Model
import {{package_name}}.domain.repositories.network.NetworkBaseApiService
{{/has_api}}{{#is_post}}import kotlinx.serialization.json.Json
{{/is_post}}import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
{{#has_api}}import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch
{{/has_api}}import javax.inject.Inject

@HiltViewModel
class {{class_name}}ViewModel @Inject constructor(
    val navigator: {{class_name}}Navigator,
{{#has_api}}    private val network: NetworkBaseApiService,
{{/has_api}}{{#is_post}}    private val json: Json,
{{/is_post}}) : ViewModel() {
    private val initialParams = {{class_name}}InitialParams()
    private val _state = MutableStateFlow({{class_name}}State(title = initialParams.title))
    val state: StateFlow<{{class_name}}State> = _state.asStateFlow()
{{#is_get}}
    init { load() }

    fun load() {
        viewModelScope.launch {
            _state.update { it.copy(response = ApiResponse.Loading) }
            val response = network.get(AppUrl.{{constant_name}}, {{class_name}}Model.serializer()).fold(
                ifLeft = { ApiResponse.Error(it) },
                ifRight = { ApiResponse.Completed(it) },
            )
            _state.update { it.copy(response = response) }
        }
    }
{{/is_get}}{{#is_post}}
    fun submit(body: {{class_name}}Model) {
        viewModelScope.launch {
            _state.update { it.copy(response = ApiResponse.Loading) }
            val response = network.post(
                AppUrl.{{constant_name}},
                json.encodeToString({{class_name}}Model.serializer(), body),
                {{class_name}}Model.serializer(),
            ).fold(
                ifLeft = { ApiResponse.Error(it) },
                ifRight = { ApiResponse.Completed(it) },
            )
            _state.update { it.copy(response = response) }
        }
    }
{{/is_post}}}
