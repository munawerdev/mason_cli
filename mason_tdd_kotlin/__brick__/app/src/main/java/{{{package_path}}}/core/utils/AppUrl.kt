package {{package_name}}.core.utils

object AppUrl {
    const val BASE_URL = "https://example.com/"
{{#has_api}}    const val {{constant_name}} = "{{feature_slug}}"
{{/has_api}}    // mason: endpoints
}
