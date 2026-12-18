package {{package_name}}.config.response

import {{package_name}}.domain.failures.network.NetworkFailure

sealed class ApiResponse<out T> {
    data object Initial : ApiResponse<Nothing>()
    data object Loading : ApiResponse<Nothing>()
    data class Completed<T>(val data: T) : ApiResponse<T>()
    data class Error(val error: NetworkFailure) : ApiResponse<Nothing>()
}

fun ApiResponse<*>.status(): Status = when (this) {
    ApiResponse.Initial -> Status.INITIAL
    ApiResponse.Loading -> Status.LOADING
    is ApiResponse.Completed -> Status.COMPLETED
    is ApiResponse.Error -> Status.ERROR
}
