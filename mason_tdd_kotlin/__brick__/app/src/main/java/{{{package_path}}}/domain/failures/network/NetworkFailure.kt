package {{package_name}}.domain.failures.network

sealed class NetworkFailure(open val message: String) {
    data class NoInternet(override val message: String = "No internet") : NetworkFailure(message)
    data class Timeout(override val message: String = "Request timed out") : NetworkFailure(message)
    data class Server(override val message: String = "Server error") : NetworkFailure(message)
    data class Unknown(override val message: String = "Unknown error") : NetworkFailure(message)
}
