import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_prefrance_login/modal/api_model.dart';

class ApiLoginHelper {
  static Future<ApiDataModel?> loginGetData(Map<String, dynamic> data) async {
    var response = await http.post(
      Uri.parse("https://edugaondev.com/firebase-api-main/api/login"),
      body: data,
    );

    if (response.statusCode == 200) {
      var resBody = response.body;
      dynamic jsonBody = jsonDecode(resBody);
      var convertToString = ApiDataModel.convertToModel(jsonBody);
      return convertToString;
    }
    return null;
  }
}
