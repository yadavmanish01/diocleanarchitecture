import 'dio_helper.dart';

class Repository {
  static final DioHelper _diohelper = DioHelper();

  Future<dynamic> PostApi(Object? reqModel) async {
    final value = await _diohelper.post(
      url: "https://reqres.in/api/register",
      requestBody: reqModel,
      isAuthRequired: true,
    );
    return value;
  }

  //getapi
  Future<dynamic> getApi(Object? reqModel) async {
    final value = await _diohelper.post(
      url: "https://reqres.in/api/register",
      requestBody: reqModel,
      isAuthRequired: true,
    );
    return value;
  }
}
