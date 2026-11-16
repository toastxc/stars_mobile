// the API uses http basic_auth, where the username and password are sent with each request.
// the app does not 'login' but this page is useful irrespective.

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stars_mobile/api/api.dart';
import 'package:stars_mobile/main.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageForm();

  void initState() {}
}

class _LoginPageForm extends State<LoginPage> {
  final oldApi = Get.find<API>();
  late final username = TextEditingController(text: oldApi.username);
  late final password = TextEditingController(text: oldApi.password);

  @override
  void dispose() {
    username.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (oldApi.loggedIn) {
      return Scaffold(
        body: Container(
          margin: EdgeInsets.all(24),
          child: Align(
            alignment: Alignment.center,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w400),
                    'You are currently logged in!',
                  ),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        setState(() {
                          var newApi = oldApi;
                          newApi.loggedIn = false;

                          Get.put<API>(newApi);
                        });
                      },
                      child: Text("Log Out"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: Container(

        margin: EdgeInsets.all(24),
        child: Align(
          alignment: Alignment.center,
          child: Container(
            decoration: BoxDecoration(),
            child: Column(
              spacing: 12,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w400),
                  'Welcome.',
                ),

                Text(
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
                  'Please, enter details below.',
                ),

                TextField(
                  controller: username,
                  enableSuggestions: false,
                  autocorrect: false,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Username",
                  ),
                ),

                TextField(
                  controller: password,
                  obscureText: true,
                  enableSuggestions: false,
                  autocorrect: false,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Password",
                  ),
                ),

                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: ButtonStyle(),
                    onPressed: () async {
                      var newApi = oldApi;
                      newApi.username = username.text;
                      newApi.password = password.text;
                      newApi.login();

                      print(newApi.username);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Loading...')),
                      );
                      var result = await newApi.studentIndex();
                      ScaffoldMessenger.of(context).removeCurrentSnackBar();
                      if (kDebugMode) {
                        print(result.$1);
                      }
                      if (result.$1 == 200) {
                        newApi.loggedIn = true;
                        Get.put<API>(newApi);

                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (context) => const MyApp(),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('HTTP ERROR: ${result.$1}')),
                        );
                      }
                    },
                    child: Text('submit'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
