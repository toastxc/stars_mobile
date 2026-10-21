import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stars_mobile/api/student/index.dart';
import 'package:stars_mobile/views/note_list/lib.dart';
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
        tags = response.$2.tags!;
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
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.sort)),

          IconButton(onPressed: () {}, icon: Icon(Icons.filter_list)),
        ],
      ),
      body: Center(
        child: ListView.builder(
          itemCount: students.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          (NoteList(studentId: students[index].id)),
                    ),
                  );
                },
                child: Text(
                  'Name: ${students[index].givenName!}, Tags: ${students[index].tags}',
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
