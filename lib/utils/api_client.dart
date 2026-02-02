import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ready_go/utils/http_constants.dart';

class ApiClient {
  static Dio createDio(Ref ref, String baseUrl) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(
          milliseconds: HttpHeadersConst.kConnectTimeOut,
        ),
        receiveTimeout: const Duration(
          milliseconds: HttpHeadersConst.kReceiveTimeOut,
        ),
        contentType: HttpHeadersConst.kApplicationJson,
        headers: {
          HttpHeadersConst.kHeaderAccept: HttpHeadersConst.kApplicationJson,
        },
      ),
    );

    if (kDebugMode) {
      dio.interceptors.add(
        LogInterceptor(
          request: true,
          responseBody: true,
          requestBody: true,
          requestHeader: true,
          responseHeader: true,
        ),
      );
     
    }
     return dio;
  }
}
