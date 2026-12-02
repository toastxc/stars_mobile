import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:stars_mobile/api/api.dart';
import 'package:stars_mobile/views/home.dart';
import 'package:stars_mobile/views/login.dart';
import 'package:stars_mobile/views/note_list/lib.dart';
import 'package:stars_mobile/views/student_list.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();

  if (kDebugMode) {
    print("Handling a background message: ${message.messageId}");
    print('Message data: ${message.data}');
    print('Message notification: ${message.notification?.title}');
    print('Message notification: ${message.notification?.body}');
  }
}

Future<void> main() async {
  var api = API(
    "https://starstafe.app/api/v1",
    "test@example.com",
    "Password1",
  );

  if (kDebugMode) {
    // api = API("http://localhost:8080/api/v1", "test@example.com", "Password1");
    api = API("https://starstafe.app/api/v1", "test@example.com", "Password1");
  }

  // firebase notification service
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final messaging = FirebaseMessaging.instance;
  final settings = await messaging.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );
  if (kDebugMode) {
    print('Permission granted: ${settings.authorizationStatus}');
  }

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  String? token = await messaging.getToken();

  if (kDebugMode) {
    print('Registration Token=$token');
  }

  api.deviceToken = token;
  api.login();

  Get.put<API>(api);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.lightBlue)),
      home: const MyHomePage(title: 'STARS'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var api = Get.find<API>();

  var dbgNoteList = ListTile();

  void onDebug() {
    setState(() {
      dbgNoteList = ListTile(
        title: const Text('dbg notelist'),
        leading: Icon(Icons.bug_report),
        selected: _selectedIndex == 3,
        onTap: () async {
          _onItemTapped(3);
          Navigator.pop(context);
        },
      );
    });
  }

  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void logOut() {
    if (!api.loggedIn) {
      _onItemTapped(2);
    }
  }

  final pages = [Home(), StudentList(), LoginPage(), NoteList(studentId: 108)];

  final titles = ["Home", "Students", "Log In", "Student Notes"];

  Drawer? drawer;

  void drawerNull() {
    if (api.loggedIn) {
      setState(() {
        drawer = Drawer(
          child: ListView(
            children: [
              ListTile(
                title: const Text('Home'),
                selected: _selectedIndex == 0,
                onTap: () {
                  _onItemTapped(0);
                  Navigator.pop(context);
                },
              ),

              ListTile(
                title: const Text('All Students'),
                leading: Icon(Icons.people),
                selected: _selectedIndex == 1,
                onTap: () async {
                  _onItemTapped(1);
                  Navigator.pop(context);
                },
              ),

              ListTile(
                title: const Text('Log in'),
                leading: Icon(Icons.account_box_rounded),
                selected: _selectedIndex == 2,
                onTap: () async {
                  _onItemTapped(2);
                  Navigator.pop(context);
                },
              ),

              dbgNoteList,
            ],
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    logOut();
    drawerNull();
    if (kDebugMode) {
      onDebug();
    }
    return Scaffold(
      drawer: drawer,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(titles[_selectedIndex]),
      ),
      body: pages[_selectedIndex],
    );
  }
}
