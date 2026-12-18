package {{package_name}}.presentation.{{feature_slug}}

import org.junit.Assert.assertEquals
import org.junit.Test
{{#has_api}}import {{package_name}}.config.response.ApiResponse
{{/has_api}}
class {{class_name}}StateTest {
    @Test fun initialState() {
        val state = {{class_name}}State()
        assertEquals("{{class_name}}", state.title)
{{#has_api}}        assertEquals(ApiResponse.Initial, state.response)
{{/has_api}}    }
}
