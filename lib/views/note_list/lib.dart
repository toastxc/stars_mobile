import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:stars_mobile/api/reminder/store.dart';
import 'package:stars_mobile/api/student/show.dart';
import 'package:stars_mobile/views/note_list/rlib.dart';
import '../../api/api.dart';

enum Choose { note, reminder }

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
      final List<int> ids = notes.map((a) => a.lecturerId!).toSet().toList();

      final response = await api.lecturersGet(ids);

      if (!mounted) return;
      if (response.$1 == 200) {
        setState(() {
          lecturers = Map.fromEntries(
            response.$2.users!.map((value) => MapEntry(value.id!, value.name!)),
          );

          loading = false;
        });
      } else {
        throw Exception('Failed to load lecturers: ${response.$1}');
      }
    } catch (e) {
      throw Exception("$e");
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

  Future<void> fetchReminders() async {
    try {
      final response = await api.studentShow(widget.studentId);
      if (!mounted) return;
      if (response.$1 == 200) {
        setState(() {
          student = response.$2.student!;
          loading = false;
        });
      } else {
        throw Exception('Failed to load reminders: ${response.$1}');
      }
    } catch (e) {
      if (!mounted) return;
    }
  }

  // ----------------------- NOTE DIALOGS -----------------------
  Future<void> _dialogDelete(BuildContext context, Notes note, API api) {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Note'),
          content: const Text('are you sure? this cannot be undone'),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Delete'),
              onPressed: () async {
                Navigator.of(context).pop();
                api.noteDelete(note.id!);
                await fetchNotes();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _dialogEdit(BuildContext context, Notes note, API api) {
    late final text = TextEditingController(text: note.content!);

    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Edit Note'),
          content: TextFormField(
            maxLines: null,
            controller: text,
            enableSuggestions: false,
            autocorrect: false,
            decoration: const InputDecoration(border: UnderlineInputBorder()),
          ),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Submit'),
              onPressed: () async {
                if (text.text.isEmpty) {
                } else {
                  Navigator.of(context).pop();
                  print(text.text);

                  var res = await api.noteEdit(note.id!, text.text);
                  print(res.$1);
                  await fetchNotes();
                }
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _dialogCreate(BuildContext context, API api) {
    late final text = TextEditingController(text: "");

    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('New Note'),
          content: TextFormField(
            maxLines: null,
            controller: text,
            enableSuggestions: false,
            autocorrect: false,
            decoration: const InputDecoration(border: UnderlineInputBorder()),
          ),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Submit'),
              onPressed: () async {
                if (text.text.isEmpty) {
                } else {
                  Navigator.of(context).pop();

                  var res = await api.noteStore(student!.id!, text.text);

                  // poll lecturers if we have not authored any notes.
                  bool contains_us = false;
                  notes.forEach((note) {
                    if (note.lecturerId == api.id) {
                      contains_us = true;
                    }
                  });

                  await fetchNotes();
                  if (!contains_us) {
                    await fetchLecturers();
                  }

                  setState(() {});
                }
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _dialogChoose(BuildContext context, API api) {
    Choose selected = .note;
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return SegmentedButton<Choose>(
                segments: const <ButtonSegment<Choose>>[
                  ButtonSegment<Choose>(
                    value: Choose.note,
                    label: Text('Note'),
                  ),
                  ButtonSegment<Choose>(
                    value: Choose.reminder,
                    label: Text('Reminder'),
                  ),
                ],
                selected: <Choose>{selected},
                onSelectionChanged: (Set<Choose> newSelection) {
                  setState(() {
                    selected = newSelection.first;
                  });
                },
              );
            },
          ),

          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Create'),
              onPressed: () async {
                Navigator.of(context).pop();

                switch (selected) {
                  case Choose.note:
                    _dialogCreate(context, api);
                    break;
                  case Choose.reminder:
                    _dialogCreateReminder(context, api);
                }
              },
            ),
          ],
        );
      },
    );
  }

  // ----------------------- REMINDER DIALOGS -----------------------

  Future<void> _dialogCreateReminder(BuildContext context, API api) {
    late final text = TextEditingController(text: "");
    DateTime selectedDate = DateTime.now();

    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('New Reminder'),
          content: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: 160.0),
            child: Column(
              children: [
                TextFormField(
                  maxLines: null,
                  controller: text,
                  enableSuggestions: true,
                  autocorrect: true,

                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Message",
                  ),
                ),
                Spacer(flex: 1),

                InputDatePickerFormField(
                  acceptEmptyDate: true,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2050),
                  onDateSaved: (date) {
                    selectedDate = date;
                  },
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),

              child: const Text('Submit'),
              onPressed: () async {
                print('test');
                print(selectedDate);

                if (text.text.isEmpty || selectedDate.toString().isEmpty) {
                } else {
                  Navigator.of(context).pop();
                  print(
                    " ${student!.id!}  ${text.text}  ${selectedDate.toString()} ",
                  );
                  var result = await api.reminderStore(
                    student!.id!,
                    text.text,
                    selectedDate.toString(),
                  );

                  // poll lecturers if we have not authored any notes or reminders.
                  bool contains_us = false;

                  await fetchReminders();
                  if (!contains_us) {
                    await fetchLecturers();
                  }

                  setState(() {});
                }
              },
            ),
          ],
        );
      },
    );
  }

  final menu = ["delete", "edit"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _dialogChoose(context, api);
        },
        child: Icon(Icons.create),
      ),
      appBar: AppBar(
        title: Text(
          '${student?.givenName ?? ''} ${student?.familyName ?? ''} ',
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
        actions: [
          // IconButton(
          //   icon: const Icon(Icons.arrow_forward),
          //   onPressed: () {
          //     Navigator.push(
          //       context,
          //       MaterialPageRoute(builder: (_) => ReminderList(studentId: student?.id)),
          //     );
          //   },
          // )
        ],
      ),
      body: Center(
        child: ListView.builder(
          itemCount: notes.length,
          itemBuilder: (context, index) {
            final note = notes[index];
            MenuAnchor? trailing;
            Color? color;
            if (note.lecturerId == api.id) {
              trailing = MenuAnchor(
                builder:
                    (
                      BuildContext context,
                      MenuController controller,
                      Widget? child,
                    ) {
                      return IconButton(
                        onPressed: () {
                          if (controller.isOpen) {
                            controller.close();
                          } else {
                            controller.open();
                          }
                        },
                        icon: const Icon(Icons.more_vert),
                        tooltip: 'Show menu',
                      );
                    },
                menuChildren: List<MenuItemButton>.generate(
                  2,
                  (int index) => MenuItemButton(
                    onPressed: () {
                      switch (index) {
                        case 0:
                          _dialogDelete(context, note, api);
                          break;
                        case 1:
                          _dialogEdit(context, note, api);

                        default:
                          break;
                      }
                    },
                    child: Text(menu[index]),
                  ),
                ),
              );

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
