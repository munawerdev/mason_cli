package {{package_name}}.presentation.{{feature_slug}}

{{#has_api}}import {{package_name}}.config.response.ApiResponse
import {{package_name}}.data.models.{{class_name}}Model

data class {{class_name}}State(
    val title: String = "{{class_name}}",
    val response: ApiResponse<{{class_name}}Model> = ApiResponse.Initial,
)
{{/has_api}}{{#is_none}}data class {{class_name}}State(val title: String = "{{class_name}}")
{{/is_none}}