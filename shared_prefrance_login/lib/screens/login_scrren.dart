import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_prefrance_login/provider/login_provider.dart';
import 'package:shared_prefrance_login/screens/home_screens.dart';
import 'package:shared_prefrance_login/screens/view_data_screen.dart';

class LoginScrren extends StatefulWidget {
  const LoginScrren({super.key});

  @override
  State<LoginScrren> createState() => _LoginScrrenState();
}

class _LoginScrrenState extends State<LoginScrren> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text("Login Screen"),
        backgroundColor: Colors.orangeAccent,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: provider.emailController,
              decoration: InputDecoration(
                label: Text("Enter your Emali"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            TextField(
              controller: provider.passwordController,
              decoration: InputDecoration(
                label: Text("Enter UYour Password"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            SizedBox(
              height: 80,
              width: 150,
              child: Padding(
                padding: const EdgeInsets.only(top: 40),
                child: ElevatedButton(
                    onPressed: () {
                      provider.getApiData(context);
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orangeAccent,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5))),
                    child: Text("Login")),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Allready have a account?  ",
                  style: TextStyle(fontSize: 15),
                ),
                InkWell(
                  child: Text(
                    "Login",
                    style: TextStyle(fontSize: 15, color: Colors.red),
                  ),
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HomeScreens(),
                        ));
                  },
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
