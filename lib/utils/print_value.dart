import 'dart:convert';

import 'package:clean_dio_project/logger.dart';

void printValue(dynamic value, {String tag = ""}) {
  try {
    var decodedJson = json.decode(value.toString()) as Map<String, dynamic>;
    logger.d(
      "JSON output: $tag ${const JsonEncoder.withIndent(" ").convert(decodedJson)}\n",
    );
  } catch (_) {
    if(value is Map){
      logger.e("JSON Output: $tag ${const JsonEncoder.withIndent(" ").convert(value)}\n");
    }else{
      logger.e("JSON output: $tag $value \n\n");
    }
  }
}
