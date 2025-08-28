// ignore_for_file: prefer_const_constructors, use_key_in_widget_constructors

import 'package:flutter/material.dart';

class History  extends StatelessWidget {
  //-- sekedar menampilkan UI saja --
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("History ")),
      body: Center(child: Text("This is History ")),
      
    );
  }
}
