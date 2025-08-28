// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, sized_box_for_whitespace

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'dart:math' as math;

class Animasi extends StatefulWidget {
  const Animasi({super.key});

  @override
  State<Animasi> createState() => _AnimasiState();
}

class _AnimasiState extends State<Animasi> {
  bool animated = true;
  late Timer _timer;
  double opacityLevel = 1.0;

  int _posisi = 1;
  double _left = 0;
  double _top = 0;

  double _wh = 100.0;

  Widget widget1() {
    return ElevatedButton(
        onPressed: () {},
        child: Text(
          "Click me!",
          style: TextStyle(fontSize: 30),
        ));
  }

  Widget widget2() {
    return TextButton(
        onPressed: () {},
        child: Text(
          "Click me!",
          style: TextStyle(fontSize: 30),
        ));
  }

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(milliseconds: 1000), (timer) {
      setState(() {
        animated = !animated;
        if (opacityLevel == 1.0) {
          opacityLevel = 0.0;
        } else {
          opacityLevel = 1.0;
        }

        _posisi++;
        if (_posisi > 4) _posisi = 1;
        if (_posisi == 1) {
          _left = 300;
          _top = 0;
          _wh = 250;
        }
        if (_posisi == 2) {
          _left = 0;
          _top = 0;
          _wh = 50;
        }
        if (_posisi == 3) {
          _left = 0;
          _top = 200;
          _wh = 250.0;
        }
        if (_posisi == 4) {
          _left = 300;
          _top = 200;
          _wh = 150.0;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Animation Test'),
      ),
      body: ListView(
        children: [
          // TweenAnimationBuilder(
          //   duration: const Duration(seconds: 20),
          //   tween: Tween<double>(begin: 0, end: 5 * math.pi),
          //   builder: (_, double angle, __) {
          //     return Transform.rotate(
          //       angle: angle,
          //       child: Image.asset('assets/images/earth.png'),
          //     );
          //   },
          // ),
          // TweenAnimationBuilder(
          //   duration: const Duration(seconds: 10),
          //   tween: ColorTween(begin: Colors.blue, end: Colors.red),
          //   builder: (_, Color? color, Widget? child) {
          //     return ColorFiltered(
          //       colorFilter: ColorFilter.mode(color!, BlendMode.modulate),
          //       child: child,
          //     );
          //   },
          //   child: Image.asset('assets/images/earth.png'),
          // ),
          Container(
              width: 400,
              height: 300,
              child: Stack(children: [
                Image.asset(
                  "assets/images/city.jpeg",
                  scale: 0.5,
                ),
                AnimatedPositioned(
                  duration: const Duration(seconds: 1),
                  curve: Curves.fastOutSlowIn,
                  left: _left,
                  top: _top,
                  child: AnimatedContainer(
                    duration: const Duration(seconds: 1),
                    width: _wh,
                    height: _wh,
                    child: Image.asset("assets/images/ufo.gif"),
                  ),
                ),
              ])),
          AnimatedSwitcher(
            duration: const Duration(seconds: 2),
            transitionBuilder: (Widget child, Animation<double> animation) {
              return RotationTransition(child: child, turns: animation);
              //return ScaleTransition(child: child, scale: animation);
            },
            child: animated ? widget1() : widget2(),
          ),
          Center(
              child: AnimatedCrossFade(
            duration: const Duration(seconds: 1),
            firstChild: Image(
                image: AssetImage("assets/images/mark.jpeg"),
                fit: BoxFit.fitWidth,
                width: 200,
                height: 240),
            secondChild: Image(
                image: AssetImage("assets/images/hulk.jpeg"),
                fit: BoxFit.fitWidth,
                width: 200,
                height: 240),
            crossFadeState:
                animated ? CrossFadeState.showFirst : CrossFadeState.showSecond,
          )),
          AnimatedContainer(
            height: animated ? 200 : 300,
            margin: EdgeInsets.all(50),
            decoration: animated
                ? BoxDecoration(
                    image: DecorationImage(
                        image: NetworkImage(
                            'https://placekitten.com/400/400?image=8'),
                        fit: BoxFit.cover),
                    border: Border.all(color: Colors.indigo, width: 10),
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.all(Radius.circular(100)))
                : BoxDecoration(
                    image: DecorationImage(
                        image: NetworkImage(
                            'https://placekitten.com/400/400?image=20'),
                        fit: BoxFit.cover),
                    border: Border.all(color: Colors.amber, width: 5),
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.all(Radius.circular(30))),
            duration: Duration(seconds: 1),
            curve: Curves.fastOutSlowIn,
          ),
          AnimatedOpacity(
            opacity: opacityLevel,
            // curve: Curves.decelerate,
            duration: Duration(seconds: 5),
            child: Image.network('https://placekitten.com/240/360?image=10'),
          ),
          Container(
              width: 250.0,
              height: 250.0,
              child: AnimatedAlign(
                alignment:
                    animated ? Alignment.topRight : Alignment.bottomRight,
                duration: Duration(
                  seconds: 1,
                ),
                curve: Curves.fastOutSlowIn,
                child:
                    Image.network('https://placekitten.com/100/100?image=12'),
              )),
          AnimatedDefaultTextStyle(
              style: animated
                  ? TextStyle(color: Colors.blue, fontSize: 60)
                  : TextStyle(color: Colors.red, fontSize: 14),
              duration: Duration(milliseconds: 1000),
              child: Center(child: Text('Hello'))),
          TextButton(
              onPressed: () {
                setState(() {
                  animated = !animated;
                });
              },
              child: Text('Animate')),
        ],
      ),
    );
  }
}
