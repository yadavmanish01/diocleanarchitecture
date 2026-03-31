import 'package:dio/dio.dart';

class DioHelper {
  Dio dio = Dio();
  Options options = Options(
    sendTimeout: Duration(seconds: 10),
    receiveTimeout: Duration(seconds: 10),
    receiveDataWhenStatusError: true,
    contentType: "application/json",
  );

  Map<String, dynamic> headers = {"isAuthRequired": "Bearer Token"};

  Future<dynamic> get({
    required String url,
    bool isAuthRequired = false,
  }) async {
    if (isAuthRequired) {
      options.headers = headers;
    }
    try {
      Response response = await dio.get(url, options: options);
    } catch (e) {
      return null;
    }
  }

  Future<dynamic> post({
    required String url,
    Object? requestBody,
    bool isAuthRequired = false,
  }) async {
    if (isAuthRequired) {
      options.headers = headers;
    }
    try {
      if(requestBody ==null){
        await dio.post(url,options: options);
      }else{
        Response response = await dio.post(
          url,
          data: requestBody,
          options: options,
        );
      }
    } catch (e) {
      return null;
    }
  }
}
