import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_prefrance_login/provider/home_provider.dart';
import 'package:shared_prefrance_login/screens/login_scrren.dart';

class ViewDataScreen extends StatefulWidget {
  const ViewDataScreen({super.key});

  @override
  State<ViewDataScreen> createState() => _ViewDataScreenState();
}

class _ViewDataScreenState extends State<ViewDataScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<HomeProvider>(context, listen: false).getUserData();
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<HomeProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text("show Data"),
        backgroundColor: Colors.orangeAccent,
        actions: [
          IconButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      backgroundColor: Colors.white,
                      title: Text('Alert!'),
                      content:
                          Text('Are you sure you want to logout you account'),
                      actions: [
                        TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text('Cancel')),
                        TextButton(
                            onPressed: () async {
                              var sharedPref =
                                  await SharedPreferences.getInstance();
                              sharedPref.setBool('login_status', false);
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginScrren(),
                                ),
                                (route) => false,
                              );
                            },
                            child: Text('Logout')),
                      ],
                    );
                  },
                );
              },
              icon: Icon(Icons.logout)),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 10,
          ),
          Text(
            "First Name:-'${provider.firstName.toString()}'",
            style: TextStyle(fontSize: 16, color: Colors.black),
          ),
          Text(
            "Last Name:-${provider.lastName}",
            style: TextStyle(fontSize: 16),
          ),
          Text(
            "Email:- ${provider.email}",
            style: TextStyle(fontSize: 16),
          ),
          Text(
            "Number:- ${provider.number}",
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
