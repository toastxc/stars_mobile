import 'package:flutter/material.dart';
import 'package:get/get.dart';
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

  @override
  void initState() {
    super.initState();
    fetchNotes();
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
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // return Scaffold(
    //   appBar: AppBar(
    //     title: Text('Notes List.'),
    //     backgroundColor: Theme.of(context).colorScheme.inversePrimary,
    //     centerTitle: true,
    //   ),
    //   body: Center(
    //     child: ListView.builder(
    //       itemCount: notes.length,
    //       itemBuilder: (context, index) {
    //         return ListTile(
    //           title: ElevatedButton(
    //             onPressed: () {
    //               // print('pressed Id: ${notes[index].id}, tied to Student: ${notes[index].studentId}');
    //             },
    //             child: Text('Id: ${notes[index].id}, Content: ${notes[index].content}'),)
    //           );
    //         }
    //       ),
    //     )
    // );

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

            

            // TODO REPLACE WITH note.id == api.id
            Icon? trailing;
            if (index % 2 == 0) {
              trailing = Icon(Icons.more_vert);
            }

            return Card(
              child: ListTile(
                title: Text(note.lecturerId!.toString()),
                subtitle: Text(note.content!.toString()),
                isThreeLine: true,
                trailing: trailing,
              ),
            );
          },
        ),
      ),
    );
  }
}
