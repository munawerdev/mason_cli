package {{package_name}}.domain.repositories.network

import arrow.core.Either
import {{package_name}}.domain.failures.network.NetworkFailure
import kotlinx.serialization.DeserializationStrategy

interface NetworkBaseApiService {
    suspend fun <T> get(path: String, deserializer: DeserializationStrategy<T>): Either<NetworkFailure, T>
    suspend fun <T> post(path: String, body: String, deserializer: DeserializationStrategy<T>): Either<NetworkFailure, T>
}
