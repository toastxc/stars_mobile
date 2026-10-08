import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:stars_mobile/api/student/index.dart';
import 'dart:convert';

import '../api/api.dart';
// import 'package:stars_mobile/api/api.dart';

class StudentList extends StatefulWidget {
  const StudentList({super.key});

  @override
  State<StudentList> createState() => _StudentListState();

  void initState() {}
}

class _StudentListState extends State<StudentList> {
  final api = Get.find<API>();

  List<Students> students = [];

  @override
  void initState() {
    super.initState();
    fetchStudents();
  }

  Future<void> fetchStudents() async {
    final response = await api.studentIndex();

    if (response.$1 == 200) {
      setState(() {
        students = response.$2.students!;
      });
    } else {
      throw Exception('Failed to load student data: ${response.$1}');
    }
  }

  @override
  Widget build(BuildContext context) {
    print(students.length.toString());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white12,
        title: Text('Student List'),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: students.length,
          itemBuilder: (context, index) {
            return ListTile(title: Text(students[index].givenName!));
          },
        ),
      ),
    );
  }
}
