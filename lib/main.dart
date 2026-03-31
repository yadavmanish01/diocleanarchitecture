import 'package:clean_dio_project/network_manager/repository.dart';
import 'package:flutter/material.dart';

import 'models/reqmodel.dart';

void main() {

  Map params= {
    "email": "eve.holt@reqres.in",
    "password": "pistol"
  };

  ReqModel reqModel = ReqModel(
      email: "eve.holt@reqres.in",
      password: "pistol"
  );
  Repository().PostApi(params);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp();
  }
}
