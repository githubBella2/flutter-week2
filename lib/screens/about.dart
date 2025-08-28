// ignore_for_file: prefer_const_constructors, use_key_in_widget_constructors, prefer_const_literals_to_create_immutables, prefer_interpolation_to_compose_strings, sized_box_for_whitespace

import 'package:flutter/material.dart';

class About extends StatelessWidget {
  List<Widget> cats() {
    List<Widget> temp = [];
    int i = 0;

    while (i < 15) {
      Widget w = Image.network("https://placekitten.com/120/120?image=" + i.toString());
      temp.add(w);
      i++;
    }
    return temp;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text("About")),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                alignment: Alignment.topCenter,
                width: 200.0,
                height: 200.0,
                color: Colors.black,
                child: AspectRatio(
                  aspectRatio: 2 / 1,
                  child: Container(color: Colors.deepOrange),
                ),
              ),
              Container(
                  color: Colors.lightGreen,
                  margin: EdgeInsets.all(10),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  width: 300.0,
                  height: 300.0,
                  child: Card(
                    child: Text("Hello World"),
                    color: Colors.lightBlue,
                  )),
              Container(
                width: 400,
                height: 400,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: NetworkImage("https://i.pravatar.cc/300?img=60"),
                        fit: BoxFit.cover),
                    border: Border.all(color: Colors.indigo, width: 10),
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    boxShadow: [
                      BoxShadow(blurRadius: 15, color: Colors.black)
                    ]),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.network("https://i.pravatar.cc/100?img=1"),
                  Image.network("https://i.pravatar.cc/100?img=2"),
                  Image.network("https://i.pravatar.cc/100?img=3"),
                ],
              ),
              Divider(
                height: 20,
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.network("https://i.pravatar.cc/100?img=1"),
                    Image.network("https://i.pravatar.cc/100?img=2"),
                    Image.network("https://i.pravatar.cc/100?img=3"),
                    Image.network("https://i.pravatar.cc/100?img=4"),
                    Image.network("https://i.pravatar.cc/100?img=5"),
                    Image.network("https://i.pravatar.cc/100?img=6"),
                    Image.network("https://i.pravatar.cc/100?img=7"),
                    Image.network("https://i.pravatar.cc/100?img=8"),
                    Image.network("https://i.pravatar.cc/100?img=9"),
                  ],
                ),
              ),
              Stack(
                children: [
                  Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage(
                              "https://placekitten.com/420/320?image=12"),
                        ),
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.all(Radius.circular(30))),
                  ),
                  Container(
                    width: 300,
                    height: 300,
                    child: Image.asset("assets/images/missing.png"),
                    alignment: Alignment.bottomCenter,
                  )
                ],
              ),
              Container(
                height:500,
                child: GridView.count(
                  crossAxisCount: 5,
                  children: cats(),
                  ),

              ),
            ],
          ),
        ));
  }
}
