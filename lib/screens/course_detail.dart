// ignore_for_file: prefer_const_constructors, use_key_in_widget_constructors, avoid_unnecessary_containers, prefer_const_constructors_in_immutables

import 'dart:js';

import 'package:flutter/material.dart';

class CourseDetail extends StatelessWidget {
  final int nomor;
  CourseDetail(this.nomor);

  List<List<String>> matkul = [
    ["Emerging Technology", 'KP A', 'Senin 07.00', 'TC 4.A', '3 SKS'],
    ["Web Framework Programming", 'KP A', 'Selasa 13.00', 'LA 02.06A', '3 SKS'],
    [
      "Special Topics in Game Development",
      'KP A',
      'Rabu 07.00',
      'TC 4.B',
      '3 SKS'
    ],
    ["Tugas Akhir", 'KP -', '-', '-', '5 SKS'],
  ];

  // Widget DetailCourse() {
  //   return
  // }

  @override
  Widget build(BuildContext context) {
    // print(nomor);

    return Scaffold(
        appBar: AppBar(title: Text("Course Detail")),
        body: Column(children: [
          Row(children: [
            Container(
                margin:
                    EdgeInsets.only(left: 600, top: 200, right: 0, bottom: 100),
                // margin: EdgeInsets.symmetric(vertical:200 , horizontal: 500),
                child: Align(
                  alignment: Alignment.center,
                  child: Text(matkul[nomor - 1][0]),
                ))
          ]),
          Row(
            
            children: [
              Container(
                // margin: EdgeInsets.all(100),
                // padding: EdgeInsets.all(100),
                margin:
                    EdgeInsets.only(left: 500, top: 10, right: 10, bottom: 0),
                width: 100,
                height: 120,
                child: Card(
                  child: Center(child: Text(matkul[nomor - 1][1])),
                ),
              ),
              Container(
                padding: EdgeInsets.all(10),
                // margin: EdgeInsets.only(left: 20, top: 300, right: 10, bottom: 100),
                width: 100,
                height: 120,
                child: Card(
                  child: Center(child: Text(matkul[nomor - 1][2])),
                ),
              ),
              Container(
                padding: EdgeInsets.all(10),

                // margin: EdgeInsets.only(left: 20, top: 300, right: 10, bottom: 100),
                width: 100,
                height: 120,
                child: Card(
                  child: Center(child: Text(matkul[nomor - 1][3])),
                ),
              ),
              Container(
                padding: EdgeInsets.all(10),

                // margin: EdgeInsets.only(left: 20, top: 300, right: 10, bottom: 100),
                width: 100,
                height: 120,
                child: Card(
                  child: Center(child: Text(matkul[nomor - 1][4])),
                ),
              ),
            ],
          ),

          
        ]));

    // appBar: AppBar(title: Text("Course Detail")), body: DetailCourse());
  }
}
