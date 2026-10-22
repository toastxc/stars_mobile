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
          PopupMenuButton<String>(
            onSelected: (String value) {
              if (value == 'sort_name_AZ') {
                setState(() {
                  students.sort((a, b) => a.givenName!.compareTo(b.givenName!),);
                });
              }

              if (value == 'sort_name_ZA') {
                setState(() {
                  students.sort((a, b) => b.givenName!.compareTo(a.givenName!),);
                });
              }

              if (value == 'sort_id_asc') {
                setState(() {
                  students.sort((a, b) => a.id!.compareTo(b.id!),);
                });
              }

              if (value == 'sort_id_desc') {
                setState(() {
                  students.sort((a, b) => b.id!.compareTo(a.id!),);
                });
              }
            },
            itemBuilder: (BuildContext context) => [
               PopupMenuItem<String>(
                  value: 'sort_name_AZ',
                  child: Text('Sort by name (A-Z)'),
                ),
                PopupMenuItem<String>(
                  value: 'sort_name_ZA',
                  child: Text('Sort by name (Z-A)'),
                ),
                PopupMenuItem<String>(
                  value: 'sort_id_asc',
                  child: Text('Sort by Id (Ascending)'),
                ),
                PopupMenuItem<String>(
                  value: 'sort_id_desc',
                  child: Text('Sort by Id (Descending)'),
                ),
            ]
          )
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
