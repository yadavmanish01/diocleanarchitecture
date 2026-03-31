import 'package:clean_dio_project/utils/print_value.dart';
import 'package:dio/dio.dart';

Dio getDio(){
  Dio dio = Dio();
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest:(RequestOptions options,handler){
        printValue(tag: "Api Url", "${options.uri}");
        printValue(tag: "Header", options.headers);
        printValue(tag: "REQUEST BODY",options.data);
        return handler.next(options);
      },
      onResponse:(Response response,ResponseInterceptorHandler handler){
        printValue(tag: "api response:", response.data);
        return handler.next(response);
      } ,
      onError:(DioException e,handler){
        printValue(tag: "Status Code:","${e.response?.statusCode??""}");
        printValue(tag: "Error data:","${e.response?.data??""}");
        if(e.response?.statusCode==400){
          //navigate to home
        }
        return handler.next(e);
      }
    )
  );
  return dio;
}