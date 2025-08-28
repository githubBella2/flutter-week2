// ignore_for_file: prefer_const_constructors, sort_child_properties_last, unused_element, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:week2/popularmovie.dart';
import 'package:week2/screens/about.dart';
import 'package:week2/screens/addrecipe.dart';
import 'package:week2/screens/basket.dart';
import 'package:week2/screens/history.dart';
import 'package:week2/screens/home.dart';
import 'package:week2/screens/login.dart';
import 'package:week2/screens/my_courses.dart';
import 'package:week2/screens/newpopmovie.dart';
import 'package:week2/screens/popularactor.dart';
import 'package:week2/screens/quiz.dart';
import 'package:week2/screens/search.dart';
import 'package:week2/screens/studentlist.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:week2/screens/topscore.dart';
import 'package:week2/screens/animasi.dart';


import 'package:shared_preferences/shared_preferences.dart';

int _currentIndex = 0;
final List<Widget> _screens = [Home(), Search(), History()];
final List<String> _title = ['Home', 'Screen', 'History'];
String active_user = "";

Future<String> checkUser() async {
  final prefs = await SharedPreferences.getInstance();
  String user_id = prefs.getString("user_id") ?? '';
  return user_id;
}

void doLogout() async {
  final prefs = await SharedPreferences.getInstance();
  prefs.remove("user_id");
  main();
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  checkUser().then((String result) {
    if (result == '') {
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
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
      routes: {
        'about': (context) => About(),
        'basket': (context) => Basket(),
        'studentlist': (context) => StudentList(),
        'mycourses': (context) => MyCourses(),
        'addrecipe': (context) => AddRecipe(),
        'quiz': (context) => Quiz(),
        'topscore':(context)=>TopScore(),
        'animation': (context) => Animasi(),
        'popularMovie': (context) => PopularMovies(),
        'popularActor': (context) => PopularActor(),
        'newmovie': (context) => NewPopMovie(),


      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  // Function Baru untuk mempersingkat di scaffold
  Widget myDrawer() {
    return Drawer(
      elevation: 16.0,
      child: Column(
        // ignore: prefer_const_literals_to_create_immutables
        children: <Widget>[
          UserAccountsDrawerHeader(
              accountName: Text(active_user),
              accountEmail: Text("xyz@gmail.com"),
              currentAccountPicture: CircleAvatar(
                  backgroundImage: NetworkImage("https://i.pravatar.cc/150"))),
          ListTile(
            title: Text("Inbox"),
            leading: Icon(Icons.inbox),
          ),
          ListTile(
            title: Text("My Basket"),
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
            leading: Icon(Icons.person),
            onTap: () {
              Navigator.pushNamed(context, "studentList");
            },
          ),
          ListTile(
            title: Text("My Courses"),
            leading: Icon(Icons.book),
            onTap: () {
              Navigator.pushNamed(context, "my_courses");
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
            leading: Icon(Icons.question_answer),
            onTap: () {
              Navigator.pushNamed(context, "quiz");
            },
          ),
          ListTile(
            title: Text("Top Score"),
            leading: Icon(Icons.score),
            onTap: () {
              Navigator.pushNamed(context, "topScore");
            },
          ),
          ListTile(
            title: Text("Animation"),
            leading: Icon(Icons.animation),
            onTap: () {
              Navigator.pushNamed(context, "animation");
            },
          ),
          ListTile(
            title: Text("Popular Movie"),
            leading: Icon(Icons.animation),
            onTap: () {
              Navigator.pushNamed(context, "popularMovie");
            },
          ),
          ListTile(
            title: Text("Popular Actor"),
            leading: Icon(Icons.animation),
            onTap: () {
              Navigator.pushNamed(context, "popularActor");
            },
          ),
          ListTile(
            title: Text("New Movie"),
            leading: Icon(Icons.animation),
            onTap: () {
              Navigator.pushNamed(context, "newmovie");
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
        ],
      ),
    );
  }

  Widget myBottomBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      fixedColor: Colors.teal,
      // ignore: prefer_const_literals_to_create_immutables
      items: [
        BottomNavigationBarItem(
          label: "Home",
          icon: Icon(Icons.home),
        ),
        BottomNavigationBarItem(
          label: "Search",
          icon: Icon(Icons.search),
        ),
        BottomNavigationBarItem(
          label: "History",
          icon: Icon(Icons.history),
        ),
      ],
      onTap: (int index) {
        setState(() {
          _currentIndex = index;
        });
      },
    );
  }

  FloatingActionButton myFAB() {
    return FloatingActionButton(
      onPressed: _incrementCounter,
      tooltip: 'Increment',
      child: const Icon(Icons.add),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(_title[_currentIndex]),
        ),
        body: _screens[_currentIndex],
        floatingActionButton: myFAB(),
        drawer: myDrawer(),
        persistentFooterButtons: <Widget>[
          ElevatedButton(
            onPressed: () {},
            child: Icon(Icons.skip_previous),
          ),
          ElevatedButton(onPressed: () {}, child: Icon(Icons.skip_next))
        ],
        bottomNavigationBar: myBottomBar()
        // This trailing comma makes auto-formatting nicer for build methods.
        );
  }
}
