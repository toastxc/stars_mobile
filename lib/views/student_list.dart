
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
// import 'package:stars_mobile/api/api.dart';


class StudentList extends StatefulWidget {
  const StudentList({super.key});

  @override
  State<StudentList> createState() => _StudentListState();

  void initState() {}
}

class _StudentListState extends State<StudentList> {
  static const String api = 'localhost:8000/api/v1';

  List students = [];

  @override
  void initState() {
    super.initState();
    fetchStudents();
  }

  Future<void> fetchStudents() async{
    final response = await http.get(Uri.parse('$api/students'));

    if (response.statusCode == 200)
    {
      var studentData = json.decode(response.body);
      return studentData;
    } else {
      throw Exception('Failed to load student data: ${response.statusCode}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white12,
        title: Text('Student List')
      ),
      body: Center(
        child: ListView.builder(
          itemCount: students.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(students[index]['name']),
            );
          }
        )
      )
    );
  }
}

