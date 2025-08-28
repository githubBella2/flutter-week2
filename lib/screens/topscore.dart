import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<String> user() async {
  final prefs = await SharedPreferences.getInstance();
  var user_id = prefs.getString("user_id") ?? "";

  return user_id;
}



class TopScore extends StatelessWidget {
  String pengguna = '';
  int point = 0;

  Future<int> topscore() async {
  final prefs = await SharedPreferences.getInstance();
  var top_point = prefs.getInt("top_point") ?? 0;

  return top_point;
}

  @override
  Widget build(BuildContext context) {
    user().then((String res) {
      pengguna = res;
      print("pe $pengguna");
    });
    topscore().then((int res) {
      point = res;
      print("po $point");
    });
    return Scaffold(
      appBar: AppBar(title: Text('Top Score')),
      body:
       Container(
        child: Column(children: [
          Text('Top Score:' + point.toString()),
          Text('By:' + pengguna.toString())
        ]),
      ),
    );
  }
}
