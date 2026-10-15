import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stars_mobile/api/student/index.dart';
import '../api/api.dart';

class StudentList extends StatefulWidget {
  const StudentList({super.key});

  @override
  State<StudentList> createState() => _StudentListState();

  void initState() {}
}

class _StudentListState extends State<StudentList> {
  final api = Get.find<API>();

  List<Students> students = [];
  List<Tags> tags = [];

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
    return Scaffold(
      // todo for future use, sorting, etc
      // appBar: AppBar(
      //   backgroundColor: Colors.white12,
      // ),
      body: Center(
        child: ListView.builder(
          itemCount: students.length,
          itemBuilder: (context, index) {
            return ListTile(
                title: ElevatedButton(
                  onPressed: () {
                    print('Button Pressed: ${students[index].givenName!}');
                    //_FetchNotes(students[index].givenName!);
                  },
                  child: Text('Name: ${students[index].givenName!}, Id: ${students[index].id}, Tags: ${tags[index]}.text'),
                ),
            );
          },
        ),
      ),
    );
  }
}
