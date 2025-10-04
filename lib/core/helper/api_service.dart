import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../error/print_failure.dart';
import '../utils/token_manager.dart';


@injectable
class ApiService {
  final _baseUrl = "https://offplan-backend-dev-a3a09c43cd21.herokuapp.com";

  late Dio dio;

  ApiService() {
    dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        headers: {"accept": "*/*"},
        connectTimeout: const Duration(seconds: 15),
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = TokenManager.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }
          return handler.next(options);
        },
      ),
    );

    // dio.interceptors.add(
    //   LogInterceptor(
    //     request: true,
    //     requestBody: true,
    //     responseBody: true,
    //     responseHeader: false,
    //   ),
    // );
  }

  Future<dynamic> get({required String endpoint ,  CancelToken? cancelToken}) async {
    var response = await dio.get(endpoint,
      cancelToken: cancelToken,
    );
    Logger.info("GET EndPoint: $endpoint");
    return response.data;
  }

  Future<dynamic> post({
    required String endpoint,
    Map<String, dynamic>? data,
    Map<String, dynamic>? headers,
  }) async {
    dio.options.headers.addAll({"Content-Type": "application/json"});
    if (headers != null) dio.options.headers.addAll(headers);

    Logger.info("POST Request: $endpoint\nData: $data");

    var response = await dio.post(endpoint, data: data);

    return response.data;
  }

  Future<dynamic> patch({
    required String endpoint,
    Map<String, dynamic>? data,
    String? overrideToken,
  }) async {
    dio.options.headers.addAll({"Content-Type": "application/json"});
    Logger.info("PATCH Request: $endpoint\nData: $data");

    var response = await dio.patch(endpoint, data: data);
    return response.data;
  }

  Future<dynamic> put({
    required String endpoint,
    Map<String, dynamic>? data,
  }) async {
    dio.options.headers.addAll({"Content-Type": "application/json"});

    var response = await dio.put(endpoint, data: data);

    return response.data;
  }

  Future<dynamic> postFormData({
    required String endpoint,
    required dynamic data,
  }) async {
    FormData formData = FormData.fromMap(data);
    dio.options.headers.addAll({"Content-Type": "multipart/form-data"});

    var response = await dio.post(endpoint, data: formData);

    return response.data;
  }

  Future<dynamic> putFormData({
    required String endpoint,
    required dynamic data,
  }) async {
    FormData formData = FormData.fromMap(data);
    dio.options.headers.addAll({"Content-Type": "multipart/form-data"});

    var response = await dio.put(endpoint, data: formData);

    return response.data;
  }
}