class ApiModel {
  ApiDataModel? data;

  ApiModel({this.data});

  static ApiModel convertApiDataToModel(Map<String, dynamic> value) {
    return ApiModel(
        data: value['data'] != null
            ? ApiDataModel.convertToModel(value['data'])
            : null);
  }
}

class ApiDataModel {
  String? firstName;
  String? lastName;
  String? email;
  String? password;
  String? number;

  ApiDataModel(
      {this.firstName, this.lastName, this.email, this.password, this.number});

  static ApiDataModel convertToModel(Map<String, dynamic> data) {
    return ApiDataModel(
        firstName: data['first_name'],
        lastName: data['last_name'],
        email: data['email'],
        password: data['password'].toString(),
        number: data['number'].toString());
  }
}
