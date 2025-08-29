import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_prefrance_login/screens/login_scrren.dart';
import 'package:shared_prefrance_login/screens/view_data_screen.dart';

class SplashScreen extends StatefulWidget {
  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    checkUser();
  }

  checkUser() async {
    SharedPreferences sharedPref = await SharedPreferences.getInstance();
    var isRegistered = sharedPref.getBool('login_status');
    Future.delayed(Duration(seconds: 3));
    if (isRegistered == true) {
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ViewDataScreen(),
          ));
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScrren()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Splas Screen"),
        backgroundColor: Colors.orangeAccent,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 70),
            child: Center(child: Image.asset("assets/images/img.png")),
          ),
          Text("Loding....")
        ],
      ),
    );
  }
}
