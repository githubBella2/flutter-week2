// ignore_for_file: prefer_const_constructors, use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:week2/screens/studentdetail.dart';

class StudentList extends StatelessWidget {
  //-- sekedar menampilkan UI saja --

  // Widget button1() {
  //   return ElevatedButton(onPressed: () {
  //     Navigator.push(
  //       context,
  //       MaterialPageRoute(
  //                     builder: (context) => ItemBasket(1, 10, "Indomie")));
  //   }, child: Text("Button 1"));
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student List")),
      body: Column(
        children: [
          Text("Student List"),
          ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => StudentDetail(33)));
              },
              child: Text("Student 33")),
          ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => StudentDetail(28)));
              },
              child: Text("Student 28")),
          ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => StudentDetail(51)));
              },
              child: Text("Student 51"))
        ],
      ),
    );
  }
}
