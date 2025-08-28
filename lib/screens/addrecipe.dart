// ignore_for_file: prefer_const_constructors, avoid_print, non_constant_identifier_names, sort_child_properties_last, unused_field

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:week2/class/recipe.dart';

class AddRecipe extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _AddRecipeState();
  }
}

class _AddRecipeState extends State<AddRecipe> {
  final TextEditingController _recipe_name_cont = TextEditingController();
  final TextEditingController _recipe_desc_cont = TextEditingController();
  int _charleft = 200;
  final TextEditingController _recipe_photo_cont = TextEditingController();
  String _recipe_category = '';
  final List _test = ['Gimana ya', 'Apa ya', 'Oke Ya'];

  @override
  void initState() {
    super.initState();
    _recipe_name_cont.text = "Your food name";
    _recipe_desc_cont.text = "Recipe of...";
    _charleft = 200 - _recipe_desc_cont.text.length;
  }

  Color getButtonColor(Set<MaterialState> states) {
    if (states.contains(MaterialState.pressed)) {
      return Colors.red;
    } else {
      return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Recipe")),
      body: Column(
        children: [
          TextField(
            // decoration:
            //     InputDecoration(label: Text("dasdadas"), hintText: "dasdasdsa"),
            controller: _recipe_name_cont,
            onChanged: (value) {
              print(_recipe_name_cont.text);
              print(value);
            },
          ),
          TextField(
            controller: _recipe_desc_cont,
            onChanged: (value) {
              setState(() {
                _charleft = 200 - value.length;
              });
            },
            keyboardType: TextInputType.multiline,
            minLines: 4,
            maxLines: null,
          ),
          Text("char left: $_charleft"),
          TextField(
            controller: _recipe_photo_cont,
            onSubmitted: (v) {
              setState(() {});
            },
          ),
          Image.network(_recipe_photo_cont.text),
          DropdownButton(
              hint: Text("Silahkan pilih category"),
              value: _recipe_category.isNotEmpty ? _recipe_category : null,
              // items: _test.map((e) {
              //   return DropdownMenuItem(
              //     child: Text(e),
              //     value: e,
              //   );
              // }).toList(),
              items: const [
                DropdownMenuItem<String>(
                  child: Text("Traditional"),
                  value: "Traditional",
                ),
                DropdownMenuItem<String>(
                  child: Text("Japanese"),
                  value: "Japanese",
                ),
                DropdownMenuItem<String>(
                  child: Text("Dessert"),
                  value: "Dessert",
                ),
                DropdownMenuItem<String>(
                  child: Text("Main Course"),
                  value: "Main Course",
                ),
              ],
              onChanged: (value) {
                setState(() {
                  _recipe_category = value.toString();
                });
              }),
          ElevatedButton(
            style: ButtonStyle(
                elevation: MaterialStateProperty.all(5),
                backgroundColor:
                    MaterialStateProperty.resolveWith(getButtonColor)),
            onPressed: () {
              recipes.add(Recipe(
                  id: recipes.length + 1,
                  name: _recipe_name_cont.text,
                  photo: _recipe_photo_cont.text,
                  desc: _recipe_desc_cont.text,
                  category: _recipe_category.toString()));
              showDialog<String>(
                  context: context,
                  builder: (BuildContext context) => AlertDialog(
                        title: Text("Recipe successfully added"),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () => Navigator.pop(context, "OK"),
                            child: const Text('OK'),
                          )
                        ],
                      ));
            },
            child: Text("Submit"),
          ),
        ],
      ),
    );
  }
}
