import 'package:flutter/material.dart';
import 'package:get/get.dart';

//import 'package:stars_mobile/api/student/index.dart';
import 'package:stars_mobile/api/student/show.dart';
import '../api/api.dart';


class NoteList extends StatefulWidget {
  final dynamic studentId;
  final dynamic studentName;

    const NoteList ({
        super.key,
        required this.studentId,
        required this.studentName,
    });

    @override
    State<NoteList> createState() => _NoteListState();

}

class _NoteListState extends State<NoteList> {
    final api = Get.find<API>();

    List<Notes> notes = [];
    bool loading = true;

    @override
    void initState() {
        super.initState();
        fetchNotes();
    }
    Future<void> fetchNotes() async {
        try {
            final response =
                await api.studentShow(widget.studentId);
            if (!mounted) return;
            if (response.$1 == 200) {
                setState(() {
                    notes = response.$2.notes ?? [];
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
        return Scaffold(
            appBar: AppBar(
                backgroundColor: Theme.of(context).colorScheme.inversePrimary,
                title: Text(widget.studentName),
                centerTitle: true,
            ),
        );
    }
}
