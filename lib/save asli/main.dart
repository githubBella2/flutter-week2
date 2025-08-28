// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:week2/screens/about.dart';
import 'package:week2/screens/addrecipe.dart';
import 'package:week2/screens/basket.dart';
import 'package:week2/screens/history.dart';
import 'package:week2/screens/home.dart';
import 'package:week2/screens/login.dart';
import 'package:week2/screens/my_courses.dart';
import 'package:week2/screens/quiz.dart';
import 'package:week2/screens/search.dart';
import 'package:week2/screens/studentlist.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:week2/screens/topscore.dart';

String active_user = "";

Future<String> checkUser() async {
  final prefs = await SharedPreferences.getInstance();
  String user_id = prefs.getString("user_id") ?? "";
  return user_id;
}

int _currentIndex = 0;
final List<Widget> _screens = [Home(), Search(), History()];

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  checkUser().then((String result) {
    if (result == "") {
      runApp(MyLogin());
    } else {
      active_user = result;
      runApp(MyApp());
    }
  });
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      routes: {
        'about': (context) => About(),
        'basket': (context) => Basket(),
        'studentlist': (context) => StudentList(),
        'mycourses': (context) => MyCourses(),
        'addrecipe': (context) => AddRecipe(),
        'quiz': (context) => Quiz(),
        'topscore':(context)=>TopScore()
      },
      theme: ThemeData(
        // This is the theme of your application.
        //
        // Try running your application with "flutter run". You'll see the
        // application has a blue toolbar. Then, without quitting the app, try
        // changing the primarySwatch below to Colors.green and then invoke
        // "hot reload" (press "r" in the console where you ran "flutter run",
        // or simply save your changes to "hot reload" in a Flutter IDE).
        // Notice that the counter didn't reset back to zero; the application
        // is not restarted.
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  void doLogout() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove("user_id");
    main();
  }

  Widget myDrawer() {
    return Drawer(
      elevation: 16.0,
      child: Column(children: <Widget>[
        UserAccountsDrawerHeader(
            accountName: Text(active_user),
            accountEmail: Text("aaa@gmail.com"),
            currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage("https://i.pravatar.cc/150"))),
        ListTile(
          title: Text("Inbox"),
          leading: Icon(Icons.inbox),
        ),
        ListTile(
          title: Text("My basket"),
          leading: Icon(Icons.shopping_basket),
          onTap: () {
            Navigator.pushNamed(context, "basket");
          },
        ),
        ListTile(
          title: Text("About"),
          leading: Icon(Icons.help),
          onTap: () {
            Navigator.pushNamed(context, "about");
          },
        ),
        ListTile(
          title: Text("Student List"),
          leading: Icon(Icons.help),
          onTap: () {
            Navigator.pushNamed(context, "studentlist");
          },
        ),
        ListTile(
          title: Text("My Courses"),
          leading: Icon(Icons.menu_book_sharp),
          onTap: () {
            Navigator.pushNamed(context, "mycourses");
          },
        ),
        ListTile(
          title: Text("Add Recipe"),
          leading: Icon(Icons.notes),
          onTap: () {
            Navigator.pushNamed(context, "addrecipe");
          },
        ),
        ListTile(
          title: Text("Quiz"),
          leading: Icon(Icons.quiz),
          onTap: () {
            Navigator.pushNamed(context, "quiz");
          },
        ),
         ListTile(
          title: Text("Top Score"),
          leading: Icon(Icons.wind_power),
          onTap: () {
            Navigator.pushNamed(context, "topscore");
          },
        ),
        Divider(),
        ListTile(
          title: Text("Logout"),
          leading: Icon(Icons.logout),
          onTap: () {
            doLogout();
          },
        ),
      ]),
    );
  }

  Widget myBottomBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex, //Yang aktif pada button pertama
      fixedColor: Colors.teal,
      onTap: (int index) {
        setState(() {
          _currentIndex = index;
        });
      },
      items: [
        BottomNavigationBarItem(label: "Home", icon: Icon(Icons.home)),
        BottomNavigationBarItem(label: "Search", icon: Icon(Icons.search)),
        BottomNavigationBarItem(label: "History", icon: Icon(Icons.history))
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: _screens[_currentIndex],
      floatingActionButton: myFAB(),
      drawer: myDrawer(),
      persistentFooterButtons: <Widget>[
        ElevatedButton(onPressed: () {}, child: Icon(Icons.skip_previous)),
        ElevatedButton(onPressed: () {}, child: Icon(Icons.skip_next)),
      ],
      bottomNavigationBar:
          myBottomBar(), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }

  FloatingActionButton myFAB() {
    return FloatingActionButton(
      onPressed: _incrementCounter,
      tooltip: 'Increment',
      child: const Icon(Icons.add),
    );
  }
}
