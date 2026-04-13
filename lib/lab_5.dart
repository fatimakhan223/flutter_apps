import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class Lab5 extends StatelessWidget {
  const Lab5({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Task1());
  }
}

class Task1 extends StatelessWidget {
  Task1({super.key});

  final player = AudioCache();
  //funtion
  Widget buildKey(Color color, String sound) {
    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(backgroundColor: color),
        onPressed: () {
          player.play(sound);
        },
        child: Text("Xylophone"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          buildKey(Colors.red, "note1.wav"),
          buildKey(Colors.orange, "note2.wav"),
          buildKey(Colors.yellow, "note3.wav"),
          buildKey(Colors.green, "note4.wav"),
          buildKey(Colors.teal, "note5.wav"),
          buildKey(Colors.blue, "note6.wav"),
          buildKey(Colors.purple, "note7.wav"),
        ],
      ),
    );
  }
}
