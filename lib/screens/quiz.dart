// ignore_for_file: prefer_const_constructors, prefer_final_fields, unused_field, unused_import, depend_on_referenced_packages

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:week2/class/question.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:week2/main.dart';

class Quiz extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return QuizState();
  }
}

class QuizState extends State<Quiz> {
  int _hitung = 10;
  int _init_value = 10;

  // int _hitung = 0;
  late Timer _timer;
  String _label = "Stop";

  List<Question> _question = [];
  int _question_no = 0;
  int _point = 0;

  void checkTopScore() async {
    final prefs = await SharedPreferences.getInstance();
    var top_point = prefs.getInt("top_point") ?? 0;

    print("1. Top point  skr = $top_point");

    if (_point > top_point) {
      prefs.setInt("top_point", _point);
      var user_id = prefs.getString("user_id") ?? "";
      prefs.setString("top_user", user_id);
    print("2. Top point  skr = $_point by $user_id");

    }
  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _question.add(Question(
        "Not a member of Avenger",
        "Ironman",
        "Spiderman",
        "Thor",
        "Hulk Hogan",
        "Hulk Hogan",
        "https://image.api.playstation.com/vulcan/img/rnd/202111/1814/n7UmKNPcZKKZNb8J1PxPWgsa.jpg"));
    _question.add(Question(
        "Not a member of Teletubbies",
        "Dipsy",
        "Patrick",
        "Laalaa",
        "Poo",
        "Patrick",
        "https://awsimages.detik.net.id/community/media/visual/2022/08/12/teletubbies-1_169.png?w=1200"));
    _question.add(Question(
        "Not a member of Justice league",
        "batman",
        "superman",
        "flash",
        "aquades",
        "aquades",
        "https://t-2.tstatic.net/tribunnewswiki/foto/bank/images/Zack-Synders-Justice-League.jpg"));
    _question.add(Question(
        "Above picture is a scene of what movie?",
        "Ghost Buster",
        "Soul",
        "Dory",
        "Moana",
        "Soul",
        "https://imgcdn.rri.co.id/__srct/b763d32e20ec5d473fd182b5c78d0964/1050343/images_23.jpeg?v=1.0.3"));
    _question.add(Question(
        "Who is the cat in Tom and Jerry?",
        "Dory",
        "Tom",
        "Jerry",
        "Kevin",
        "Tom",
        "https://mmc.tirto.id/image/2016/06/24/TomandJerry_ratio-16x9.jpg"));
    _question.add(Question(
        "Which colour is Dora The Explorer’s backpack?",
        "Purple",
        "Blue",
        "Yellow",
        "Pink",
        "Purple",
        "https://4.bp.blogspot.com/-1AIVRcNxgW8/WlveijN_EGI/AAAAAAABOzE/IPGTKESyzUMjj_q3LDUWwNU0Or-GelVAgCKgBGAs/s1600/Dora%2B1.png"));
    _question.add(Question(
        "Who is Mickey Mouse’s girlfriend?",
        "Minnie Mouse",
        "Tom",
        "Jennie",
        "Cinderella",
        "Minnie Mouse",
        "https://cdn1-production-images-kly.akamaized.net/A-FqCuLTK_ppSABv3QLscl261-k=/469x260/smart/filters:quality(75):strip_icc():format(webp)/kly-media-production/medias/2455126/original/083859200_1543122881-waduh-ternyata-mickey-mouse-dan-winnie-the-pooh-bisa-bikin-bodoh.jpg"));
    _question.add(Question(
        "Above picture is a scene of what movie?",
        "Frozen",
        "Minion",
        "Spongebob Squarepants",
        "Ice Age",
        "Minion",
        "https://cdn-2.tstatic.net/tribunnews/foto/bank/images/adegan-film-animasi-minions.jpg"));
    _question.add(Question(
        "What is the most popular song in that movie?",
        "Spirited Away",
        "Always With Me",
        "Castle in the Sky",
        "Remember Me",
        "Remember Me",
        "https://decode.uai.ac.id/wp-content/uploads/2017/12/Coco-Movie-Mexican-Box-Office-Record-Pixar.jpg"));
    _question.add(Question(
        "Where did the movie come from?",
        "Japan",
        "Filipina",
        "Kamboja",
        "Laos",
        "Japan",
        "https://i.ytimg.com/vi/QBx-tqgcQgA/maxresdefault.jpg"));

    // timer ready, lgsung dijalankan
    _timer = Timer.periodic(Duration(milliseconds: 1000), (timer) {
      setState(() {
        _hitung--;
        if (_hitung == 0) {
          _hitung = _init_value;
          _question_no++;
          // if (_question_no > _question.length - 1) {
          if (_question_no == 5) {
            _question_no = 0;
          }
        }
      });
    });

    _question.shuffle();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _timer.cancel();
    _hitung = 0;

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // rtn scafold
    return Scaffold(
      appBar: AppBar(title: Text("Quiz")),
      body: Center(
        child: Column(
          children: [
            // LinearPercentIndicator(
            //   center: Text(formatTime(_hitung)),
            //   width: MediaQuery.of(context).size.width,
            //   lineHeight: 20.0,
            //   percent: 1 - (_hitung / _init_value),
            //   progressColor: Colors.red,
            // ),
            CircularPercentIndicator(
              radius: 85.0,
              lineWidth: 20.0,
              percent: 1 - (_hitung / _init_value),
              center: Text(formatTime(_hitung)),
              progressColor: Colors.red,
            ),
            Text(formatTime(_hitung),
                // _hitung.toString(),
                style: TextStyle(fontSize: 24)),
            Image(
              image: NetworkImage(_question[_question_no].image),
              width: 300,
            ),
            Text(_question[_question_no].narration),
            TextButton(
                onPressed: () {
                  checkAnswer(_question[_question_no].option_a);
                },
                child: Text("A. " + _question[_question_no].option_a)),
            TextButton(
                onPressed: () {
                  checkAnswer(_question[_question_no].option_b);
                },
                child: Text("B. " + _question[_question_no].option_b)),
            TextButton(
                onPressed: () {
                  checkAnswer(_question[_question_no].option_c);
                },
                child: Text("C. " + _question[_question_no].option_c)),
            TextButton(
                onPressed: () {
                  checkAnswer(_question[_question_no].option_d);
                },
                child: Text("D. " + _question[_question_no].option_d)),

            // ElevatedButton(
            //     onPressed: () {
            //       if (_timer.isActive) {
            //         _timer.cancel();
            //         setState(() {
            //           _label = "Start";
            //         });
            //       } else {
            //         setState(() {
            //           _label = "Stop";
            //         });
            //         _timer =
            //             Timer.periodic(Duration(milliseconds: 1000), (timer) {
            //           setState(() {
            //             _hitung--;
            //           });
            //         });
            //       }
            //     },
            //     child: Text("$_label")),

            // ElevatedButton(
            //     onPressed: () {
            //       _timer.cancel();
            //     },
            //     child: Text("Stop")),
            // ElevatedButton(
            // onPressed: () {
            // if(_timer.isActive==false){
            //     _timer =
            //       Timer.periodic(Duration(milliseconds: 1000), (timer) {
            //     setState(() {
            //       _hitung++;
            //     });
            //   });

            //   // }

            // },
            // child: Text('Start')),
          ],
        ),
      ),
    );
  }

  String formatTime(int hitung) {
    var hours = (hitung ~/ 3600).toString().padLeft(2, "0");
    var minutes = ((hitung % 3600) ~/ 60).toString().padLeft(2, "0");
    var seconds = ((hitung % 60).toString().padLeft(2, "0"));

    return "$hours:$minutes:$seconds";
  }

  void checkAnswer(String answer) {
    setState(() {
      if (answer == _question[_question_no].answer) {
        _point += 100;
      }
      _question_no++;
      // if (_question_no > _question.length - 1) {
      if (_question_no == 5) {
        finishQuiz();
      }
      _hitung = _init_value;
    });
  }

  void finishQuiz() {
    _timer.cancel();
    _question_no = 0;

    checkTopScore();

    showDialog(
        context: context,
        builder: (BuildContext context) => AlertDialog(
              title: Text("Quiz"),
              content: Text("Your Point is $_point"),
              actions: [
                TextButton(
                    onPressed: () {
                      Navigator.pop(context, "OK");
                      Navigator.pop(context);
                    },
                    child: Text("OK"))
              ],
            ));
  }
}
