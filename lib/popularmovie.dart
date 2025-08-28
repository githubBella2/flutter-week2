// ignore_for_file: prefer_final_fields, prefer_const_constructors

import 'dart:convert';
import 'dart:js';

import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:http/http.dart' as http;
import 'package:week2/class/poppmovie.dart';
import 'package:week2/screens/detailpop.dart';

class PopularMovies extends StatefulWidget {
  const PopularMovies({super.key});

  @override
  State<PopularMovies> createState() => _PopularMoviesState();
}

class _PopularMoviesState extends State<PopularMovies> {
  String _txtcari = "";
  String _temp = "waiting API respond...";
  List<PopMovie> PMs = [];

  Future<String> fetchData() async {
    final response =
       
        await http.post(
            
            Uri.parse("https://ubaya.fun/flutter/160419107/flutter/getmovies.php"),
            // await http.post(Uri.http("localhost:8888", "/flutter/getmovies.php"),
            body: {"cari": _txtcari});
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to read API');
    }
  }

  Widget DaftarPopMovies2(data) {
    List<PopMovie> PMs2 = [];
    Map json = jsonDecode(data);
    for (var mov in json["data"]) {
      // PopMovie pm = PopMovie.fromJson(mov);

      PMs2.add(PopMovie.fromJson(mov));
    }

    return ListView.builder(
        itemBuilder: (BuildContext ctx, int index) {
          // ignore: unnecessary_new
          return new Card(
              child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.movie, size: 30),
                title: Text(PMs2[index].title),
                subtitle: Text(PMs2[index].overview),
              )
            ],
          ));
          // return Text(PMs2[index].title.toString());
        },
        itemCount: PMs2.length);
  }

  Widget DaftarPopMovies(PopMovs) {
    if (PopMovs != null) {
      return ListView.builder(
          itemBuilder: (BuildContext ctx, int index) {
            // ignore: unnecessary_new
            return new Card(
                child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                ListTile(
                  leading: Icon(Icons.movie, size: 30),
                  // title: Text(PopMovs[index].title),
                  // subtitle: Text(PopMovs[index].overview),
                  title: GestureDetector(
                      child: Text(PMs[index].title),
                      onTap: () {
                        Navigator.push(
                          ctx,
                          MaterialPageRoute(
                            builder: (context) =>
                                DetailPop(movieID: PMs[index].id),
                          ),
                        );
                      }),
                )
              ],
            ));
            // return Text(PopMovs[index].title.toString());
          },
          itemCount: PopMovs.length);
    } else {
      return CircularProgressIndicator();
    }
  }

  bacaData() {
    PMs.clear();
    Future<String> data = fetchData();
    data.then((value) {
      Map json = jsonDecode(value);
      for (var mov in json["data"]) {
        // PopMovie pm = PopMovie.fromJson(mov);

        PMs.add(PopMovie.fromJson(mov));
      }
      setState(() {
        //dipakai utk mengubah variabel/value yg konek ke ui
        // _temp = value;
        // _temp = PMs[10].overview;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Popular Movie")),
      body: ListView(children: [
        TextFormField(
          decoration: InputDecoration(
              icon: Icon(Icons.search), labelText: "Judul mengandung kata:"),
          onFieldSubmitted: (value) {
            _txtcari = value;
            bacaData();
          },
        ),
        Container(
          height: MediaQuery.of(context).size.height / 2,
          child: DaftarPopMovies(PMs),
          /*child: FutureBuilder(
            future: fetchData(),
            builder: ((context, snapshot) {
              if (snapshot.hasData) {
                return Text(snapshot.data.toString());
              } else {
                return Center(child: CircularProgressIndicator());
              }
            }),
          ),*/
          // child: DaftarPopMovies(PMs),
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
