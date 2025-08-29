import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_prefrance_login/helper/api_helper.dart';
import 'package:shared_prefrance_login/screens/login_scrren.dart';

class HomeProvider with ChangeNotifier {
  var firstNameController = TextEditingController();
  var lastNameController = TextEditingController();
  var emailNameController = TextEditingController();
  var passwordNameController = TextEditingController();
  var numberNameController = TextEditingController();
  String firstName = '';
  String lastName = '';
  String email = '';
  String number = '';

  setAPiData(BuildContext context) async {
    var data = {
      "first_name": firstNameController.text,
      "last_name": lastNameController.text,
      "email": emailNameController.text,
      "password": passwordNameController.text,
      "number": numberNameController.text,
    };
    var getData = await ApiHelper.signupGetData(data);

    if (getData != null) {
      var sharedPref = await SharedPreferences.getInstance();
      sharedPref.setString("firstname", firstNameController.text);
      sharedPref.setString("lastname", lastNameController.text);
      sharedPref.setString("email", emailNameController.text);
      sharedPref.setString("number", numberNameController.text);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('signup success')));
      Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => LoginScrren(),
          ));
      notifyListeners();
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('signup failed!')));
    }
  }

  getUserData() async {
    var sharedPref = await SharedPreferences.getInstance();
    firstName = sharedPref.getString('firstname') ?? 'null';
    lastName = sharedPref.getString('lastname') ?? 'null';
    email = sharedPref.getString('email') ?? 'null';
    number = sharedPref.getString('number') ?? 'null';
    notifyListeners();
  }
}
