import 'package:bestie/Blocs/blocs.dart';
import 'package:bestie/Controllers/Splash/splash_controller.dart';
import 'package:bestie/Models/api_result.dart';
import 'package:bestie/Utils/routs_utils.dart';
import 'package:bestie/Utils/storage_utils.dart';
import 'package:bestie/Widgets/show_internet_connection_alert.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData, MultipartFile, Response;
import 'package:path_provider/path_provider.dart';

import 'web_controllers.dart';
import 'web_methods.dart';

class BaseHttpRequest {
  static final BaseHttpRequest instance = BaseHttpRequest._internal();

  static const String baseRequestUrl = 'https://api.knwme.app/api/';
  static const String baseFileRequestUrl = 'http://91.98.199.84:3000';

  late Dio dio;

  final Map<String, CancelToken> _cancelTokens = {};

  BaseHttpRequest._internal() {
    dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 25),
        receiveTimeout: const Duration(seconds: 25),
        sendTimeout: const Duration(seconds: 25),
        contentType: 'application/json',
        responseType: ResponseType.json,
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await StorageUtils.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
            options.headers['x-language'] =
                await StorageUtils.getLangActive() ?? 'en';
          }
          print('➡️ [${options.method}] ${options.uri}');
          print('➡️ Body: ${options.data}');
          handler.next(options);
        },
        onResponse: (response, handler) {
          print('✅ [${response.statusCode}] ${response.requestOptions.uri}');
          handler.next(response);
        },
        onError: (DioException e, handler) async {
          print('❌ [${e.response?.statusCode}] ${e.requestOptions.uri}');

          // وقتی 401 گرفتیم
          if (e.response?.statusCode == 401) {

            bool canStart = await Blocs.infoBlock.updateToken();
            if (canStart) {
              // ری‌تایم همان درخواست با توکن جدید
              final opts = e.requestOptions;
              final newOptions = Options(
                method: opts.method,
                headers: opts.headers,
                contentType: opts.contentType,
                responseType: opts.responseType,
              );

              try {
                final response = await dio.request(
                  opts.path,
                  data: opts.data,
                  queryParameters: opts.queryParameters,
                  options: newOptions,
                  cancelToken: opts.cancelToken,
                  onReceiveProgress: opts.onReceiveProgress,
                  onSendProgress: opts.onSendProgress,
                );
                return handler.resolve(response);
              } on DioException catch (e) {
                return handler.next(e);
              }
            }
          }

          handler.next(e);
        },
      ),
    );
  }

  CancelToken _getNewToken(String key) {
    cancelRequest(key);
    final token = CancelToken();
    _cancelTokens[key] = token;
    return token;
  }

  void cancelRequest(String key) {
    if (_cancelTokens.containsKey(key)) {
      _cancelTokens[key]?.cancel("لغو شد توسط کاربر");
      _cancelTokens.remove(key);
    }
  }

  Future<bool> _hasConnection() async {
    final connectivity = await Connectivity().checkConnectivity();
    if (connectivity == ConnectivityResult.none) {
      await showDialog(
        context: Get.context!,
        barrierDismissible: false,
        builder: (_) => const AlertDialog(
          backgroundColor: Colors.transparent,
          contentPadding: EdgeInsets.zero,
          content: ShowInternetConnectionAlert(),
        ),
      );
      return false;
    }
    return true;
  }

  bool _isTimeout(DioException e) =>
      e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout;

  Future<ApiResult?> makeHttpRequest({
    WebMethods? webMethod,
    required WebController webController,
    WebController? optionalWebMethod,
    String? pathVariable,
    Map<String, dynamic> body = const {},
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    required bool withToken,
    required String type,
    String? requestKey,
    int retryCount = 1,
  }) async {
    if (!await _hasConnection()) return null;

    final Uri pathUri = makePath(
      webMethod: webMethod,
      webController: webController,
      optionalController: optionalWebMethod,
      pathVariable: pathVariable,
      queryParameters: queryParameters,
    );

    if (withToken) {
      headers = {
        'Authorization': 'Bearer ${await StorageUtils.getToken()}',
      };
    }

    print('header: \n$headers');

    final key =
        requestKey ?? '${webController.name}_${webMethod?.name ?? 'custom'}';
    final token = _getNewToken(key);

    int attempts = 0;
    while (attempts <= retryCount) {
      try {
        late Response response;
        switch (type.toLowerCase()) {
          case 'get':
            response = await dio.getUri(
              pathUri,
              options: Options(
                headers: headers,
                contentType: 'application/json',
              ),
              cancelToken: token,
            );
            break;
          case 'post':
            response = await dio.postUri(
              pathUri,
              data: body,
              options: Options(
                headers: headers,
                contentType: 'application/json',
              ),
              cancelToken: token,
            );
            break;
          case 'put':
            response = await dio.putUri(
              pathUri,
              data: body,
              options: Options(
                headers: headers,
                contentType: 'application/json',
              ),
              cancelToken: token,
            );
            break;
          case 'patch':
            response = await dio.patchUri(
              pathUri,
              data: body,
              options: Options(
                headers: headers,
                contentType: 'application/json',
              ),
              cancelToken: token,
            );
            break;
          case 'delete':
            response = await dio.deleteUri(
              pathUri,
              data: body,
              options: Options(
                headers: headers,
                contentType: 'application/json',
              ),
              cancelToken: token,
            );
            break;
          default:
            throw UnsupportedError('Unsupported request type: $type');
        }

        print('[RESPONSE] : ${response.data}');
        _cancelTokens.remove(key);

        // ✅ اگر statusCode = 400 بود، داده‌ی API رو مستقیم برگردون
        if (response.statusCode == 400) {
          return ApiResult(
            statusCode: response.statusCode,
            body: response.data,
          );
        }

        return ApiResult(
          statusCode: response.statusCode,
          body: response.data,
        );
      } on DioException catch (e) {
        if (CancelToken.isCancel(e)) {
          print("⛔ درخواست لغو شد: ${e.message}");
          return null;
        }

        if (_isTimeout(e) && attempts < retryCount) {
          attempts++;
          await Future.delayed(const Duration(seconds: 2));
          continue;
        }

        // ✅ در صورتی که خطای 400 از سمت سرور باشه
        if (e.response?.statusCode == 400) {
          return ApiResult(
            statusCode: 400,
            body: e.response?.data,
          );
        }

        return ApiResult(
          statusCode: e.response?.statusCode ?? 500,
          body: {'message': e.message ?? 'خطا در ارتباط با سرور'},
        );
      }
    }
    return null;
  }


  Future<ApiResult?> makeFileHttpRequest({
    required WebController webController,
    WebMethods? webMethod,
    WebController? optionalWebMethod,
    Map<String, String>? headers,
    Map<String, String>? fields,
    required List<MultipartFile> files,
    String? pathVariable,
    Map<String, dynamic>? queryParameters,
    String? requestKey,
    int retryCount = 1,
  }) async {
    if (!await _hasConnection()) return null;

    final Uri pathUri = makePath(
      webMethod: webMethod,
      webController: webController,
      optionalController: optionalWebMethod,
      pathVariable: pathVariable,
      queryParameters: queryParameters,
    );

    final key =
        requestKey ?? '${webController.name}_${webMethod?.name ?? 'custom'}';
    final token = _getNewToken(key);

    final formData = FormData.fromMap({...?fields, 'files': files});

    int attempts = 0;
    while (attempts <= retryCount) {
      try {
        final response = await dio.postUri(
          pathUri,
          data: formData,
          options: Options(headers: headers),
          cancelToken: token,
          onSendProgress: (sent, total) {
            print('📤 Uploading: ${(sent / total * 100).toStringAsFixed(0)}%');
          },
        );

        _cancelTokens.remove(key);
        return ApiResult(statusCode: response.statusCode, body: response.data);
      } on DioException catch (e) {
        if (CancelToken.isCancel(e)) {
          print("⛔ درخواست لغو شد: ${e.message}");
          return null;
        }
        if (_isTimeout(e) && attempts < retryCount) {
          attempts++;
          await Future.delayed(const Duration(seconds: 2));
          continue;
        }
        return ApiResult(
          statusCode: e.response?.statusCode ?? 500,
          body: {'message': e.message ?? 'خطا در ارسال فایل'},
        );
      }
    }
    return null;
  }

  Future<ApiResult?> downloadFile({
    required String url,
    String? saveAs,
    void Function(int received, int total)? onProgress,
    String? requestKey,
    int retryCount = 1,
  }) async {
    if (!await _hasConnection()) return null;

    final key = requestKey ?? url;
    final token = _getNewToken(key);

    try {
      final dir = await getApplicationDocumentsDirectory();
      final filePath = '${dir.path}/${saveAs ?? url.split('/').last}';

      int attempts = 0;
      while (attempts <= retryCount) {
        try {
          final response = await dio.download(
            url,
            filePath,
            onReceiveProgress: (count, total) {
              print(
                '📥 Downloading: ${(count / total * 100).toStringAsFixed(0)}%',
              );
              if (onProgress != null) onProgress(count, total);
            },
            cancelToken: token,
          );

          _cancelTokens.remove(key);

          return ApiResult(
            statusCode: response.statusCode,
            body: {'path': filePath},
          );
        } on DioException catch (e) {
          if (CancelToken.isCancel(e)) {
            print("⛔ دانلود لغو شد: ${e.message}");
            return null;
          }
          if (_isTimeout(e) && attempts < retryCount) {
            attempts++;
            await Future.delayed(const Duration(seconds: 2));
            continue;
          }
          return ApiResult(
            statusCode: e.response?.statusCode ?? 500,
            body: {'message': 'خطا در دانلود فایل'},
          );
        }
      }
    } catch (e) {
      return ApiResult(
        statusCode: 500,
        body: {'message': 'خطا در دانلود فایل'},
      );
    }
    return null;
  }

  Uri makePath({
    required WebController webController,
    WebMethods? webMethod,
    WebController? optionalController,
    String? pathVariable,
    Map<String, dynamic>? queryParameters,
  }) {
    final List<String> parts = [];
    if (optionalController != null) parts.add(optionalController.name);
    parts.add(webController.name);
    if (webMethod != null) parts.add(webMethod.name);
    if (pathVariable != null) parts.add(pathVariable);
    final path = parts.join('/').replaceAll('_', '-');
    final fullUrl = '$baseRequestUrl$path';
    return Uri.parse(fullUrl).replace(queryParameters: queryParameters);
  }
}
