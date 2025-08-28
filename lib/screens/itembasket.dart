// ignore_for_file: prefer_const_constructors, use_key_in_widget_constructors, prefer_const_constructors_in_immutables

import 'package:flutter/material.dart';

class ItemBasket extends StatelessWidget {
  //-- sekedar menampilkan UI saja --

  final int id;
  final int count;
  final String name;

  ItemBasket(this.id, this.count, this.name);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Item Basket")),
      body: Center(child: Text("Item $name ($id) sejumlah $count buah")),
    );
  }
}
