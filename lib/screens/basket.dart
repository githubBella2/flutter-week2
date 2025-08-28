// ignore_for_file: prefer_const_constructors, use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:week2/class/recipe.dart';
import 'package:week2/screens/itembasket.dart';

class Basket extends StatefulWidget {
  const Basket({super.key});

  @override
  State<Basket> createState() => _BasketState();
}

class _BasketState extends State<Basket> {
  Widget resep() {
    return ListView.builder(
      itemCount: recipes.length,
      itemBuilder: ((context, i) {
        return Card(
            child: Column(children: [
          Padding(
              padding: EdgeInsets.all(15),
              child: Text(recipes[i].name + i.toString())),
          Padding(
              padding: EdgeInsets.all(15), child: Text(recipes[i].category)),
          // Text(recipes[i].name),
          Image(image: NetworkImage(recipes[i].photo)),
          Padding(
            padding: EdgeInsets.all(15),
            child: Text(recipes[i].desc),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                recipes.removeAt(i);
              });
            },
            child: Text('Remove'),
          ),
          // Text(recipes[i].desc)
        ]));
      }),
    );
  }

  List<Widget> widRecipes() {
    List<Widget> temp = [];
    int i = 0;
    print(recipes.length);

    for (var i = 0; i < recipes.length; i++) {
      Widget w = Card(
          child: Column(children: [
        Padding(padding: EdgeInsets.all(15), child: Text(recipes[i].name)),
        Padding(padding: EdgeInsets.all(15), child: Text(recipes[i].category)),
        // Text(recipes[i].name),
        Image(image: NetworkImage(recipes[i].photo)),
        Padding(
          padding: EdgeInsets.all(15),
          child: Text(recipes[i].desc),
        ),
        ElevatedButton(
          onPressed: () {
            setState(() {
              recipes.removeAt(i);
              // temp.removeAt(i);

              // print("object " + recipes[i].name.toString());
            });
          },
          child: Text('Remove'),
        ),
        // Text(recipes[i].desc)
      ]));

      temp.add(w);
    }

    // while (i < recipes.length) {
    //   // Widget w = Card(child: Text(recipes[i].name));
    //   Widget w = Card(
    //       child: Column(children: [
    //     Padding(
    //         padding: EdgeInsets.all(15),
    //         child: Text(recipes[i].name + i.toString())),
    //     Padding(padding: EdgeInsets.all(15), child: Text(recipes[i].category)),
    //     // Text(recipes[i].name),
    //     // Image(image: NetworkImage(recipes[i].photo)),
    //     Padding(
    //       padding: EdgeInsets.all(15),
    //       child: Text(recipes[i].desc),
    //     ),
    //     ElevatedButton(
    //       onPressed: () {
    //         setState(() {
    //           recipes.removeAt(i);
    //           temp.removeAt(i);

    //           // print("object " + recipes[i].name.toString());
    //         });
    //       },
    //       child: Text('Remove'),
    //     ),
    //     // Text(recipes[i].desc)
    //   ]));

    //   temp.add(w);
    //   i++;
    //   print("Tampang " + temp.length.toString());
    // }
    return temp;
  }

  @override
  void initState() {
    super.initState();
    widRecipes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Basket")), 
    body:
    //  resep()
            SingleChildScrollView(
          child: Column(children: [
            Text("Your Basket"),
            ListView(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              children: widRecipes(),
            ),
            Divider(height: 10)
          ]),
        ));
        // );
  }
}







    // Column(children: [
    //   Text("Produk kami"),
    //   ElevatedButton(
    //       onPressed: () {
    //         Navigator.push(
    //             context,
    //             MaterialPageRoute(
    //                 builder: (context) => ItemBasket(1, 10, "Indomie")));
    //       },
    //       child: Text("Indomie")),
    //   ElevatedButton(
    //       onPressed: () {
    //         Navigator.push(
    //             context,
    //             MaterialPageRoute(
    //                 builder: (context) => ItemBasket(2, 8, "Mie Sedap")));
    //       },
    //       child: Text("Indomie"))
    // ]),
    // );