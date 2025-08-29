import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_prefrance_login/modal/api_model.dart';

class ApiHelper {
  static Future<ApiModel?> signupGetData(Map<String, dynamic> data) async {
    var response = await http.post(
        Uri.parse("https://edugaondev.com/firebase-api-main/api/signup"),
        body: data);
    print(response.body);
    print(response.request?.headers);
    if (response.statusCode == 200) {
      var resBody = response.body;
      dynamic jsonBody = jsonDecode(resBody);
      var convertToString = ApiModel.convertApiDataToModel(jsonBody);
      return convertToString;
    }
    return null;
  }
}
