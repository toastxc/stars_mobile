import 'dart:convert';

import 'package:http_auth/http_auth.dart' as http_auth;
import 'package:stars_mobile/api/student/index.dart';
import 'package:stars_mobile/api/student/show.dart';

class API {
  final String username;
  String password;
  final String url;
  http_auth.BasicAuthClient? client;

  API(this.url, this.username, this.password);

  void login() {
    client = http_auth.BasicAuthClient(username, password);
    password = "REDACTED";
  }

  // API CALLS
  Future<StudentIndexResult> studentIndex() async {
    final response = await client!.get(Uri.parse("$url/students/"));
    return StudentIndexResult.fromJson(jsonDecode(response.body));
  }

  Future<StudentShowResult> studentShow(int studentId) async {
    final response = await client!.get(Uri.parse("$url/students/$studentId"));
    return StudentShowResult.fromJson(jsonDecode(response.body));
  }


}
