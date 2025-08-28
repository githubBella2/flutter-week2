// ignore_for_file: prefer_const_constructors, use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:week2/screens/course_detail.dart';

class MyCourses extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Courses ")),
      body: SingleChildScrollView(
          child: Row(
        children: [
          Column(children: [
            Container(
              width: 300,
              height: 300, 
              child:Image.asset("assets/images/yubella.jpeg")
            ),
            Container(
              child: Text("Margareta Yubella M.M.K"),
            ),
            Container(
              child: Text("160419107"),
            ),
            Container(
              child: Text("Informatics-IMES"),
            ),
            Container(
              child: Text("Gasal 2022-2023"),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 700, vertical: 10),
              child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => CourseDetail(1)));
                  },
                  child: Text("EmerTech(A)")),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 700, vertical: 10),
              child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => CourseDetail(2)));
                  },
                  child: Text("WFP(A)")),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 700, vertical: 10),
              child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => CourseDetail(3)));
                  },
                  child: Text("STIGD(A)")),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 700, vertical: 10),
              child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => CourseDetail(4)));
                  },
                  child: Text("TA(-)")),
            ),
          ]),
        ],
      )),
    );
  }
}
