import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import '../errors/exceptions.dart';

/// Configura y proporciona un cliente HTTP [Dio] con interceptores de seguridad.
class DioClient {
  DioClient._();

  static Dio create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.addAll([_LoggingInterceptor(), _ErrorInterceptor()]);

    return dio;
  }
}

class _LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // El log solo se realiza en modo debug para evitar filtrar datos en producción.
    assert(() {
      // ignore: avoid_print
      print('[HTTP] ${options.method} ${options.uri}');
      return true;
    }());
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    assert(() {
      // ignore: avoid_print
      print('[HTTP ERROR] ${err.response?.statusCode} ${err.message}');
      return true;
    }());
    handler.next(err);
  }
}

class _ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw const NetworkException(
          'Connection timed out. Check your internet connection.',
        );
      case DioExceptionType.connectionError:
        throw const NetworkException('No internet connection.');
      case DioExceptionType.badResponse:
        final statusCode = err.response?.statusCode ?? 0;
        if (statusCode == 404) {
          throw ServerException('Pokémon not found.', statusCode);
        }
        throw ServerException(
          err.response?.statusMessage ?? 'Server error.',
          statusCode,
        );
      default:
        throw ServerException(err.message ?? 'Unexpected error.');
    }
  }
}
