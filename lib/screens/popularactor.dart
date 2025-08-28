import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:http/http.dart' as http;
import 'package:week2/class/pop_actor.dart';

class PopularActor extends StatefulWidget {
  const PopularActor({super.key});

  @override
  State<PopularActor> createState() => _PopularActorState();
}

class _PopularActorState extends State<PopularActor> {
  String _temp = "waiting API respond...";
  List<PopActor> PMs = [];

  Future<String> fetchData() async {
    final response =
            // Uri.parse("https://ubaya.fun/flutter/160419107/flutter/getmovies.php"),
    
        await http.get(
            Uri.parse("https://ubaya.fun/flutter/160419107/flutter/getperson.php"),

          // Uri.https("localhost:8888", "/flutter/getperson.php")
          );
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to read API');
    }
  }

  Widget DaftarPopActor(PopActs) {
     if (PopActs != null) {
      return ListView.builder(
          itemBuilder: (BuildContext ctx, int index) {
            return Text(PopActs[index].name.toString());
          },
          itemCount: PopActs.length);
    }else {
      return CircularProgressIndicator();
    }
  }

  bacaData() {
    Future<String> data = fetchData();
    data.then((value) {
      Map json = jsonDecode(value);
      for (var act in json["data"]) {
        // PopMovie pm = PopMovie.fromJson(mov);

        PMs.add(PopActor.fromJson(act));
      }
      setState(() {
        //dipakai utk mengubah variabel/value yg konek ke ui
        // _temp = value;
        _temp = PMs[10].name;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Popular Actor")),
      body: ListView(children: [
        Container(
            height: MediaQuery.of(context).size.height, 
            child: DaftarPopActor(PMs)
           
            )
        // Text(_temp)
      ]),
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    bacaData();
  }
}
