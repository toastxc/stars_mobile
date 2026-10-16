// the API uses http basic_auth, where the username and password are sent with each request.
// the app does not 'login' but this page is useful irrespective.

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stars_mobile/api/api.dart';
import 'package:stars_mobile/main.dart';
// import 'package:stars_mobile/mat';
import 'package:stars_mobile/views/student_list.dart';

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
      return Center(
        child: Column(
          children: [
            Text('logged in!'),
            FilledButton(
              onPressed: () {
                setState(() {
                  var newApi = oldApi;
                  newApi.loggedIn = false;

                  Get.put<API>(newApi);
                });
              },
              child: Text("Log Out"),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        TextFormField(
          controller: username,
          enableSuggestions: false,
          autocorrect: false,
          decoration: const InputDecoration(
            border: UnderlineInputBorder(),
            labelText: "Username",
          ),
        ),
        TextFormField(
          controller: password,

          obscureText: true,
          enableSuggestions: false,
          autocorrect: false,
          decoration: const InputDecoration(
            border: UnderlineInputBorder(),
            labelText: "Password",
          ),
        ),

        FilledButton(
          onPressed: () async {
            var newApi = oldApi;
            newApi.username = username.text;
            newApi.password = password.text;
            newApi.login();

            print(newApi.username);

            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('Loading...')));
            var result = await newApi.studentIndex();
            ScaffoldMessenger.of(context).removeCurrentSnackBar();
            print(result.$1);
            if (result.$1 == 200) {
              newApi.loggedIn = true;
              Get.put<API>(newApi);

              Navigator.push(
                context,
                MaterialPageRoute<void>(builder: (context) => const MyApp()),
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('HTTP ERROR: ${result.$1}')),
              );
            }
          },
          child: Text('submit'),
        ),
      ],
    );
  }
}
