import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_prefrance_login/helper/api_login_helper.dart';
import 'package:shared_prefrance_login/screens/view_data_screen.dart';

class LoginProvider with ChangeNotifier {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  getApiData(BuildContext context) async {
    var data = {
      'email': emailController.text,
      'password': passwordController.text,
    };
    var getData = await ApiLoginHelper.loginGetData(data);
    if (getData != null) {
      var sharedPref = await SharedPreferences.getInstance();
      sharedPref.setBool('login_status', true);

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Login success')));
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ViewDataScreen(),
          ));
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Login failed!')));
    }
  }
}
