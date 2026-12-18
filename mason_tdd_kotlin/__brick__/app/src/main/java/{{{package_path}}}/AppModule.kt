package {{package_name}}

import {{package_name}}.data.repositories.network.NetworkBaseApiServiceImpl
import {{package_name}}.domain.repositories.network.NetworkBaseApiService
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import kotlinx.serialization.json.Json
import okhttp3.OkHttpClient
import javax.inject.Singleton

@Module
@InstallIn(SingletonComponent::class)
object AppModule {
    @Provides @Singleton fun provideJson(): Json = Json { ignoreUnknownKeys = true }
    @Provides @Singleton fun provideClient(): OkHttpClient = OkHttpClient()
    @Provides @Singleton fun provideNetwork(impl: NetworkBaseApiServiceImpl): NetworkBaseApiService = impl
}
