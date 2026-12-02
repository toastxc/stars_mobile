// import 'package:material_ui/material_ui.dart';
// import 'package:get/get.dart';
// import 'package:stars_mobile/api/reminder/store.dart';
// import 'package:stars_mobile/api/student/show.dart';
// import '../../api/api.dart';
//
// class ReminderList extends StatefulWidget {
//   final dynamic studentId;
//
//   const ReminderList({super.key, required this.studentId});
//
//   @override
//   State<ReminderList> createState() => _ReminderListState();
// }
//
// class _ReminderListState extends State<ReminderList> {
//   final api = Get.find<API>();
//
//   List<Reminder> reminders = [];
//   Student? student;
//   bool loading = true;
//   Map<int, String> lecturers = {};
//
//   @override
//   void initState() {
//     super.initState();
//     builder();
//   }
//
//   Future<void> builder() async {
//     await fetchReminders();
//     await fetchLecturers();
//
//     if(!mounted) return;
//     setState(() {
//       loading = false;
//     });
//   }
//
//   Future<void> fetchLecturers() async {
//     try {
//       final List<int> ids = reminders.map((a) => a.lecturerId!).toSet().toList();
//
//       final response = await api.lecturersGet(ids);
//
//       if (!mounted) return;
//       if (response.$1 == 200) {
//         setState(() {
//           lecturers = Map.fromEntries(
//             response.$2.users!.map((value) => MapEntry(value.id!, value.name!)),
//           );
//
//           loading = false;
//         });
//       } else {
//         throw Exception('Failed to load lecturers: ${response.$1}');
//       }
//     } catch (e) {
//       throw Exception("$e");
//     }
//   }
//
//   Future<void> fetchReminders() async {
//     try {
//       final response = await api.studentShow(widget.studentId);
//       if (!mounted) return;
//       if (response.$1 == 200) {
//         setState(() {
//           reminders = response.$2.reminders ?? [];
//           student = response.$2.student!;
//           loading = false;
//         });
//       } else {
//         throw Exception('Failed to load reminders: ${response.$1}');
//       }
//     } catch (e) {
//       if (!mounted) return;
//     }
//   }
//   // ----------------------- REMINDER DIALOGS -----------------------
//
//   Future<void> _dialogCreateReminder(BuildContext context, API api) {
//     late final text = TextEditingController(text: "");
//     DateTime selectedDate = DateTime.now();
//
//     return showDialog<void>(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: const Text('New Reminder'),
//           content: ConstrainedBox(
//             constraints: BoxConstraints(maxHeight: 160.0),
//             child: Column(
//               children: [
//                 TextFormField(
//                   maxLines: null,
//                   controller: text,
//                   enableSuggestions: true,
//                   autocorrect: true,
//
//                   decoration: const InputDecoration(
//                     border: OutlineInputBorder(),
//                     labelText: "Message",
//                   ),
//                 ),
//                 Spacer(flex: 1),
//
//                 InputDatePickerFormField(
//                   initialDate: DateTime.now(),
//                   firstDate: DateTime.now(),
//                   lastDate: DateTime(2050),
//                   onDateSaved: (date) {
//                     selectedDate = date;
//                   },
//                 ),
//               ],
//             ),
//           ),
//           actions: <Widget>[
//             TextButton(
//               style: TextButton.styleFrom(
//                 textStyle: Theme.of(context).textTheme.labelLarge,
//               ),
//
//               child: const Text('Submit'),
//               onPressed: () async {
//                 Navigator.of(context).pop();
//
//                 await api.reminderStore(
//                   student!.id!,
//                   text.text,
//                   selectedDate.toIso8601String(),
//                 );
//
//
//                 // poll lecturers if we have not authored any notes or reminders.
//                 bool contains_us = false;
//                 reminders.forEach((reminder) {
//                   if (reminder.lecturerId == api.id) {
//                     contains_us = true;
//                   }
//                 });
//
//                 await fetchReminders();
//                 if (!contains_us) {
//                   await fetchLecturers();
//                 }
//
//                 setState(() {});
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   Future<void> _dialogDeleteReminder(BuildContext context, Reminder reminder, API api) {
//     return showDialog<void>(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: const Text('Delete Note'),
//           content: const Text('are you sure? this cannot be undone'),
//           actions: <Widget>[
//             TextButton(
//               style: TextButton.styleFrom(
//                 textStyle: Theme.of(context).textTheme.labelLarge,
//               ),
//               child: const Text('Delete'),
//               onPressed: () async {
//                 Navigator.of(context).pop();
//                 api.reminderDelete(reminder.id!);
//                 await fetchReminders();
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   Future<void> _dialogEditReminder(BuildContext context, Reminder reminder, API api) {
//     late final text = TextEditingController(text: reminder.reason!);
//
//     return showDialog<void>(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: const Text('Edit Note'),
//           content: TextFormField(
//             maxLines: null,
//             controller: text,
//             enableSuggestions: false,
//             autocorrect: false,
//             decoration: const InputDecoration(border: UnderlineInputBorder()),
//           ),
//           actions: <Widget>[
//             TextButton(
//               style: TextButton.styleFrom(
//                 textStyle: Theme.of(context).textTheme.labelLarge,
//               ),
//               child: const Text('Submit'),
//               onPressed: () async {
//                 Navigator.of(context).pop();
//                 print(text.text);
//
//                 var res = await api.reminderEdit(reminder.id!, text.text);
//                 print(res.$1);
//                 await fetchReminders();
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   final menu = ["delete", "edit"];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         floatingActionButton: FloatingActionButton(
//           onPressed: () {
//             _dialogCreateReminder(context, api);
//           },
//           child: Icon(Icons.create),
//         ),
//         appBar: AppBar(
//           title: Text(
//             'Reminders (${student?.givenName ?? ''} ${student?.familyName ?? ''}) ',
//           ),
//           backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//           centerTitle: true,
//         ),
//         body: Center(
//           child: ListView.builder(
//             itemCount: reminders.length,
//             itemBuilder: (context, index) {
//               final reminder = reminders[index];
//
//               MenuAnchor? trailing;
//               Color? color;
//               if (reminder.lecturerId == api.id) {
//                 trailing = MenuAnchor(
//                   builder:
//                       (
//                       BuildContext context,
//                       MenuController controller,
//                       Widget? child,
//                       ) {
//                     return IconButton(
//                       onPressed: () {
//                         if (controller.isOpen) {
//                           controller.close();
//                         } else {
//                           controller.open();
//                         }
//                       },
//                       icon: const Icon(Icons.more_vert),
//                       tooltip: 'Show menu',
//                     );
//                   },
//                   menuChildren: List<MenuItemButton>.generate(
//                     2,
//                         (int index) => MenuItemButton(
//                       onPressed: () {
//                         switch (index) {
//                           case 0:
//                             _dialogDeleteReminder(context, reminder, api);
//                             break;
//                           case 1:
//                             _dialogEditReminder(context, reminder, api);
//
//                           default:
//                             break;
//                         }
//                       },
//                       child: Text(menu[index]),
//                     ),
//                   ),
//                 );
//
//                 color = Theme.of(context).colorScheme.primaryContainer;
//               }
//
//               String title;
//               var content = lecturers[reminder.lecturerId!];
//               if (content != null) {
//                 title = content;
//               } else {
//                 title = ". . .";
//               }
//
//               return Card(
//                 child: ListTile(
//                   title: Text(title),
//                   subtitle: Text(reminder.reason!.toString()),
//                   trailing: trailing,
//                   tileColor: color,
//                 ),
//               );
//             },
//           ),
//         ),
//
//     );
//   }
//
// }
