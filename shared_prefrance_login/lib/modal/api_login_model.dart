class ApiLoginModel {
  String? email;
  String? password;

  ApiLoginModel({this.email, this.password});

  static ApiLoginModel convertToModel(Map<String, dynamic> data) {
    return ApiLoginModel(email: data['email'], password: data['password']);
  }
}
