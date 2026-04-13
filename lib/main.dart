import 'package:flutter/material.dart';
//import 'lab_3.dart';
//import 'lab_5.dart';
//import 'lab_6.dart';
import 'lab_7.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Lab7(), debugShowCheckedModeBanner: false);
  }
}

class Lab1 extends StatelessWidget {
  const Lab1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Flutter Lab - 1 Task 1-5"),
        backgroundColor: Colors.deepPurple,
        centerTitle: false,
      ),
      body: Center(child: Text("Fatima Waseem")),
    );
  }
}

class Task6 extends StatefulWidget {
  const Task6({super.key});

  @override
  State<Task6> createState() => _Task6State();
}

class _Task6State extends State<Task6> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Flutter Lab - 1 Task 6-10"),
        backgroundColor: Colors.deepPurple,
        centerTitle: false,
      ),
      body: Column(
        children: [
          Row(
            children: [
              Text("First "),
              const SizedBox(width: 20),
              Text("second "),
              const SizedBox(width: 20),
              Text("Third "),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: 200,
            height: 200,
            color: Colors.white,
            child: Image.asset('./images/about us.png'),
          ),
          const SizedBox(height: 10),
          Text("Image using network"),
          Container(
            width: 200,
            height: 200,
            color: Colors.white,
            child: Image.network(
              "https://tse3.mm.bing.net/th/id/OIP.Ukq-bhi6C21PJZ2MkOyn6AHaEJ?pid=Api&P=0&h=220",
            ),
          ),
        ],
      ),
    );
  }
}
