import 'dart:convert';

import 'package:http_auth/http_auth.dart' as http_auth;
import 'package:stars_mobile/api/lecturer/query.dart';
import 'package:stars_mobile/api/lecturer/whoami.dart';
import 'package:stars_mobile/api/note/destroy.dart';
import 'package:stars_mobile/api/note/edit.dart';
import 'package:stars_mobile/api/note/store.dart';
import 'package:stars_mobile/api/reminder/destroy.dart';
import 'package:stars_mobile/api/reminder/edit.dart';
import 'package:stars_mobile/api/reminder/store.dart';
import 'package:stars_mobile/api/student/index.dart';
import 'package:stars_mobile/api/student/show.dart';

class API {
  String username;
  String password;
  String url;
  http_auth.BasicAuthClient? client;
  // laravel user ID
  int? id;
  // device ID for firebase
  String? deviceToken;
  bool loggedIn = false;

  API(this.url, this.username, this.password);

  Future<http_auth.BasicAuthClient?> login() async {
    client = http_auth.BasicAuthClient(username, password);

    var res = await signin(deviceToken ?? '');
    id = res.$2;

    return client;
  }

  // API CALLS
  Future<(int, StudentIndexResult)> studentIndex() async {
    final response = await client!.get(Uri.parse("$url/students/"));
    return (
      response.statusCode,
      StudentIndexResult.fromJson(jsonDecode(response.body)),
    );
  }

  Future<(int, StudentShowResult)> studentShow(int studentId) async {
    final response = await client!.get(Uri.parse("$url/students/$studentId"));
    return (
      response.statusCode,
      StudentShowResult.fromJson(jsonDecode(response.body)),
    );
  }

  Future<(int, NoteStoreResult)> noteStore(
    int studentId,
    String content,
  ) async {
    final response = await client!.post(
      Uri.parse("$url/notes?student_id=$studentId"),
      body: NoteEditBody(content: content).toJson(),
    );
    return (
      response.statusCode,
      NoteStoreResult.fromJson(jsonDecode(response.body)),
    );
  }

  Future<(int, NoteDestroyResult)> noteDelete(int noteId) async {
    final response = await client!.delete(Uri.parse("$url/notes/$noteId"));
    return (
      response.statusCode,
      NoteDestroyResult.fromJson(jsonDecode(response.body)),
    );
  }

  Future<(int, NoteStoreResult)> noteEdit(int noteId, String content) async {
    final response = await client!.put(
      Uri.parse("$url/notes/$noteId"),
      body: NoteEditBody(content: content).toJson(),
    );
    return (
      response.statusCode,
      NoteStoreResult.fromJson(jsonDecode(response.body)),
    );
  }

  Future<(int, ReminderStoreResult?)> reminderStore(
    int studentId,
    String reason,
    String iso8601string,
  ) async {
    final response = await client!.post(
      Uri.parse("$url/reminders?student_id=$studentId"),
      body: ReminderEditBody(reason: reason).toJson(),
    );
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return (
        response.statusCode,
        ReminderStoreResult.fromJson(jsonDecode(response.body)),
      );
    } else {
      return (response.statusCode, null);
    }
  }

  Future<(int, ReminderDestroyResult)> reminderDelete(int studentId) async {
    final response = await client!.delete(
      Uri.parse("$url/reminders/$studentId"),
    );
    return (
      response.statusCode,
      ReminderDestroyResult.fromJson(jsonDecode(response.body)),
    );
  }

  Future<(int, ReminderStoreResult)> reminderEdit(
    int reminderId,
    String reason,
  ) async {
    final response = await client!.put(
      Uri.parse("$url/reminders/$reminderId"),
      body: ReminderEditBody(reason: reason).toJson(),
    );
    return (
      response.statusCode,
      ReminderStoreResult.fromJson(jsonDecode(response.body)),
    );
  }

  Future<(int, LecturersResult)> lecturersGet(List<int> list) async {
    final query = (jsonEncode(list));

    final uri = "$url/lecturers?query=$query";

    final response = await client!.get(Uri.parse(uri));

    return (
      response.statusCode,
      LecturersResult.fromJson(jsonDecode(response.body)),
    );
  }

  Future<(int, int)> signin(String deviceToken) async {
    final uri = "$url/signin?device_token=$deviceToken";

    final response = await client!.get(Uri.parse(uri));

    if (response.statusCode != 200) {
      return (response.statusCode, -1);
    }

    final result = WhoamiResult.fromJson(jsonDecode(response.body)).id ?? -1;

    return (response.statusCode, result);
  }
}
