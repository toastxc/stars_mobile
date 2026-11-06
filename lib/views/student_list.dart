import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stars_mobile/api/student/index.dart';
import 'package:stars_mobile/views/note_list/lib.dart';
import '../api/api.dart';
import 'package:hexcolorconvert/hexcolor.dart';

class StudentList extends StatefulWidget {
  const StudentList({super.key});

  @override
  State<StudentList> createState() => _StudentListState();

  void initState() {}
}

class _StudentListState extends State<StudentList> {
  final api = Get.find<API>();
  final TextEditingController _searchandfilter = TextEditingController();

  List<Students> students = [];
  List<Tags> tags = [];

  List<Students> _filteredStudents = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchStudents();
    _filteredStudents = students;
    _searchandfilter.addListener(_performSearch);
  }

  Future<void> fetchStudents() async {
    final response = await api.studentIndex();

    if (response.$1 == 200) {
      setState(() {
        students = response.$2.students!;
        tags = response.$2.tags!;
        _filteredStudents = List<Students>.from(students);
      });
    } else {
      throw Exception('Failed to load student data: ${response.$1}');
    }
  }

  @override
  void dispose() {
    _searchandfilter.dispose();
    super.dispose();
  }

  Future<void> _performSearch() async {
    setState(() {
      _isLoading = true;
    });

    await fetchStudents();

    final searchQuery = _searchandfilter.text.toLowerCase();

    setState(() {
      _filteredStudents = students
          .where(
            (students) =>
                students.givenName!.toLowerCase().contains(searchQuery) ||
                students.familyName!.toLowerCase().contains(searchQuery) ||
                students.id!.toString().toLowerCase().contains(searchQuery),
          )
          .toList(growable: true);

      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: TextField(
          controller: _searchandfilter,
          style: const TextStyle(color: Color.fromARGB(181, 255, 255, 255)),
          cursorColor: Colors.white,
          decoration: const InputDecoration(
            hintText: '...Search...',
            hintStyle: TextStyle(color: Colors.white54),
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            onSelected: (String value) {
              final student = _filteredStudents;

              if (value == 'sort_given_name_AZ') {
                setState(() {
                  student.sort((a, b) => a.givenName!.compareTo(b.givenName!));
                });
              }

              if (value == 'sort_given_name_ZA') {
                setState(() {
                  student.sort((a, b) => b.givenName!.compareTo(a.givenName!));
                });
              }

              if (value == 'sort_last_name_AZ') {
                setState(() {
                  student.sort((a, b) => a.familyName!.compareTo(b.familyName!));
                });
              }

              if (value == 'sort_last_name_ZA') {
                setState(() {
                  student.sort((a, b) => b.familyName!.compareTo(a.familyName!));
                });
              }

              if (value == 'sort_id_asc') {
                setState(() {
                  student.sort((a, b) => a.id!.compareTo(b.id!));
                });
              }

              if (value == 'sort_id_desc') {
                setState(() {
                  student.sort((a, b) => b.id!.compareTo(a.id!));
                });
              }
            },
            itemBuilder: (BuildContext context) => [
              PopupMenuItem<String>(
                value: 'sort_given_name_AZ',
                child: Text('Sort by given name (A-Z)'),
              ),
              PopupMenuItem<String>(
                value: 'sort_given_name_ZA',
                child: Text('Sort by given name (Z-A)'),
              ),
              PopupMenuItem<String>(
                value: 'sort_last_name_AZ',
                child: Text('Sort by family name (A-Z)'),
              ),
              PopupMenuItem<String>(
                value: 'sort_last_name_ZA',
                child: Text('Sort by family name (Z-A)'),
              ),
              PopupMenuItem<String>(
                value: 'sort_id_asc',
                child: Text('Sort by Id (Ascending)'),
              ),
              PopupMenuItem<String>(
                value: 'sort_id_desc',
                child: Text('Sort by Id (Descending)'),
              ),
            ],
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Colors.blueGrey),
            )
          : ListView.builder(
              itemCount: _filteredStudents.length,
              itemBuilder: (context, index) {
                final student = _filteredStudents[index];

                if (student.tags != null && student.tags!.isNotEmpty) {
                  return Center(
                    child: ListTile(
                      title: Card(
                        elevation: 2,
                        child: Column(
                              children: [
                                SizedBox(
                                  width: 180,
                                  height: 30,
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                          (NoteList(studentId: student.id)),
                                        ),
                                      );
                                    },
                                    child: Text(
                                      'Name: ${student.givenName!} ${student.familyName!}, Id: ${student.id!}',
                                      style: TextStyle(fontSize: 18),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ), 
                              
                                Card(
                                  elevation: 2,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(9.0),
                                      color: 
                                        student.tags!
                                          .map((id)=>tags
                                          .firstWhere((tag) => tag.id == id).color).join(' ,').toColor()
                                        ), 
                                      child: SizedBox(
                                        width: 150,
                                        height: 20,
                                        child: Text(
                                          'Tags: ${student.tags!
                                            .map((id)=>tags
                                            .firstWhere((tag) => tag.id == id).text).join(' ,')}',
                                            textAlign: TextAlign.center,
                                        ),
                                      ),
                                    )
                                  ),
                              ]
                            ),
                      ),
                    )
                  );
                } else {
                      return Center(
                        child: ListTile(
                          title: Card(
                            elevation: 2,
                            child: SizedBox(
                              width: 180,
                              height: 60,
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                        (NoteList(studentId: student.id)),
                                    ),
                                  );
                                },
                          
                                  child: Text(
                                      'Name: ${student.givenName!} ${student.familyName!}, Id: ${student.id!}',
                                      style: TextStyle(fontSize: 18),
                                      textAlign: TextAlign.center,
                                    ),
                              ),
                            ),
                          ),
                        )
                      );
                }
              },
            ),
    );
  }
}
