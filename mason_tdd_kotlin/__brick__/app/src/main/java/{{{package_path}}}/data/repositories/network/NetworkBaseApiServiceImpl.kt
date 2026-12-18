package {{package_name}}.data.repositories.network

import arrow.core.Either
import {{package_name}}.core.utils.AppUrl
import {{package_name}}.domain.failures.network.NetworkFailure
import {{package_name}}.domain.repositories.network.NetworkBaseApiService
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import kotlinx.serialization.DeserializationStrategy
import kotlinx.serialization.SerializationException
import kotlinx.serialization.json.Json
import okhttp3.HttpUrl.Companion.toHttpUrl
import okhttp3.MediaType.Companion.toMediaType
import okhttp3.OkHttpClient
import okhttp3.Request
import okhttp3.RequestBody.Companion.toRequestBody
import java.io.IOException
import java.net.SocketTimeoutException
import java.net.UnknownHostException
import javax.inject.Inject

class NetworkBaseApiServiceImpl @Inject constructor(
    private val client: OkHttpClient,
    private val json: Json,
) : NetworkBaseApiService {
    override suspend fun <T> get(path: String, deserializer: DeserializationStrategy<T>) =
        execute(path, null, deserializer)

    override suspend fun <T> post(path: String, body: String, deserializer: DeserializationStrategy<T>) =
        execute(path, body, deserializer)

    private suspend fun <T> execute(
        path: String,
        body: String?,
        deserializer: DeserializationStrategy<T>,
    ): Either<NetworkFailure, T> = withContext(Dispatchers.IO) {
        try {
            val url = AppUrl.BASE_URL.toHttpUrl().resolve(path)
                ?: return@withContext Either.Left(NetworkFailure.Unknown("Invalid path"))
            val request = Request.Builder().url(url).apply {
                if (body != null) post(body.toRequestBody("application/json".toMediaType()))
            }.build()
            client.newCall(request).execute().use { response ->
                if (!response.isSuccessful) {
                    Either.Left(NetworkFailure.Server("HTTP ${response.code}"))
                } else {
                    Either.Right(json.decodeFromString(deserializer, response.body.string()))
                }
            }
        } catch (_: UnknownHostException) {
            Either.Left(NetworkFailure.NoInternet())
        } catch (_: SocketTimeoutException) {
            Either.Left(NetworkFailure.Timeout())
        } catch (e: IOException) {
            Either.Left(NetworkFailure.Unknown(e.message ?: "IO error"))
        } catch (e: SerializationException) {
            Either.Left(NetworkFailure.Unknown(e.message ?: "Invalid response"))
        }
    }
}
