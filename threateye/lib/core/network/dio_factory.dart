import 'package:dio/dio.dart';
import 'package:threateye/config/constants/api_constants.dart';

/// Factory for creating a configured [Dio] instance.
/// Interceptors and headers will be added here when the API is ready.
class DioFactory {
  DioFactory._();

  static Dio createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(milliseconds: ApiConstants.connectTimeoutMs),
        receiveTimeout: const Duration(milliseconds: ApiConstants.receiveTimeoutMs),
        sendTimeout: const Duration(milliseconds: ApiConstants.sendTimeoutMs),
        headers: {
          'Content-Type': ApiConstants.contentTypeJson,
          'Accept': ApiConstants.contentTypeJson,
        },
        responseType: ResponseType.json,
      ),
    );

    _addInterceptors(dio);
    return dio;
  }

  static void _addInterceptors(Dio dio) {
    // Auth token interceptor — will inject Bearer token from secure storage
    // dio.interceptors.add(AuthInterceptor());

    // Logging interceptor (dev only)
    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
      ),
    );
  }
}