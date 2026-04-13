import 'package:flutter/material.dart';
import 'dart:math';

class Lab7 extends StatefulWidget {
  @override
  State<Lab7> createState() => _Lab7State();
}

class _Lab7State extends State<Lab7> {
  Color boxcolor = Colors.lightBlueAccent;
  double borderRadius = 0;
  Color getRandomColor() {
    return Color(Random().nextInt(0xffffffff));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            children: [
              GestureDetector(
                //on sigle Tap
                onTap: () {
                  setState(() {
                    boxcolor = getRandomColor();
                  });
                },

                //on double Tap
                onDoubleTap: () {
                  setState(() {
                    borderRadius = borderRadius == 0 ? 100 : 0;
                  });
                },

                //on Long press
                onLongPress: () {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Reseting")));
                  setState(() {
                    borderRadius = 0;
                    boxcolor = Colors.lightBlueAccent;
                  });
                },
                child: Container(
                  width: 200,
                  height: 200,
                  margin: EdgeInsets.only(top: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(borderRadius),
                    color: boxcolor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
