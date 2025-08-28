// ignore_for_file: prefer_const_constructors, use_key_in_widget_constructors, prefer_const_constructors_in_immutables

import 'package:flutter/material.dart';

class StudentDetail extends StatelessWidget {
  final int nomor;
  StudentDetail(this.nomor);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text("Course Detail")),
        body: Center(
            child: Image.network("https://i.pravatar.cc/300?img=$nomor")
          ));
  }
}
// Image.network("https://i.pravatar.cc/300?img=33")