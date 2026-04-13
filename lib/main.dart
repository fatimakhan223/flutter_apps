import 'package:flutter/material.dart';
import 'lab_7.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: Lab7(), debugShowCheckedModeBanner: false);
  }
}

class Lab1 extends StatelessWidget {
  const Lab1({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text("Lab 1 Content")));
  }
}

class Lab2 extends StatelessWidget {
  const Lab2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter Lab - 1 Task 1-5"),
        backgroundColor: Colors.deepPurple,
      ),
      backgroundColor: Colors.blueGrey,
      body: SafeArea(
        child: Column(
          children: [
            const Center(child: Text("Fatima Waseem")),
            Container(
              height: 250,
              width: 250,
              margin: const EdgeInsets.all(25.0),
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              color: Colors.white,
            ),
          ],
        ),
      ),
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
        title: const Text("Flutter Lab - 1 Task 6-10"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          const Row(
            children: [
              Text("First "),
              SizedBox(width: 20),
              Text("second "),
              SizedBox(width: 20),
              Text("Third "),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: 200,
            height: 200,
            color: Colors.white,
            child: Image.asset(
              'images/about_us.png',
            ), // Ensure this is in pubspec.yaml
          ),
          const SizedBox(height: 10),
          const Text("Image using network"),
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

// Fixed naming and brackets for Task 2, 3, and 4
class Task2 extends StatelessWidget {
  const Task2({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.blueGrey,
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Icon(Icons.favorite),
            SizedBox(height: 60.0),
            Icon(Icons.thumb_up),
            Icon(Icons.share),
          ],
        ),
      ),
    );
  }
}
