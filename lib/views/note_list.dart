import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stars_mobile/api/lecturer/query.dart';
import 'package:stars_mobile/api/student/show.dart';
import '../api/api.dart';

class NoteList extends StatefulWidget {
  final dynamic studentId;

  const NoteList({super.key, required this.studentId});

  @override
  State<NoteList> createState() => _NoteListState();
}

class _NoteListState extends State<NoteList> {
  final api = Get.find<API>();

  List<Notes> notes = [];
  Student? student;
  bool loading = true;
  Map<int, String> lecturers = {};

  @override
  void initState() {
    super.initState();
    builder();
  }

  Future<void> builder() async {
    await fetchNotes();
    await fetchLecturers();
    setState(() {});
  }

  Future<void> fetchLecturers() async {
    try {
      print("does it run at all?");

      final List<int> ids = notes.map((a) => a.lecturerId!).toSet().toList();
      print("ids: $ids");

      final response = await api.lecturersGet(ids);

      print("post request");

      if (!mounted) return;
      if (response.$1 == 200) {
        print("sucess");
        setState(() {
          lecturers = Map.fromEntries(
            response.$2.users!.map((value) => MapEntry(value.id!, value.name!)),
          );

          loading = false;
        });
      } else {
        print("ERROR ${response.$1}");

        throw Exception('Failed to load notes: ${response.$1}');
      }
    } catch (e) {
      throw Exception("$e");

      if (!mounted) return;
      setState(() {
        loading = false;
      });
    }
  }

  Future<void> fetchNotes() async {
    try {
      final response = await api.studentShow(widget.studentId);
      if (!mounted) return;
      if (response.$1 == 200) {
        setState(() {
          notes = response.$2.notes ?? [];
          student = response.$2.student!;
          loading = false;
        });
      } else {
        throw Exception('Failed to load notes: ${response.$1}');
      }
    } catch (e) {
      if (!mounted) return;
    }
  }

  @override
  Widget build(BuildContext context) {
    print(lecturers);

    return Scaffold(
      appBar: AppBar(
        title: Text('Notes List'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: Center(
        child: ListView.builder(
          itemCount: notes.length,
          itemBuilder: (context, index) {
            final note = notes[index];

            Icon? trailing;
            var color;
            if (index % 2 == 0) {
              trailing = Icon(Icons.more_vert);
              color = Theme.of(context).colorScheme.primaryContainer;
            }

            String title;
            var content = lecturers[note.lecturerId!];
            if (content != null) {
              title = content;
            } else {
              title = ". . .";
            }

            return Card(
              child: ListTile(
                title: Text(title),
                subtitle: Text(note.content!.toString()),
                // isThreeLine: true,
                trailing: trailing,
                tileColor: color,
              ),
            );
          },
        ),
      ),
    );
  }
}
