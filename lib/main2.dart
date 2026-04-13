import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: Task1());
  }
}

// 1. The Widget Class
class Task1 extends StatefulWidget {
  const Task1({super.key});

  @override
  State<Task1> createState() => _Task1State();
}

// 2. The State Class (Where logic and the UI live)
class _Task1State extends State<Task1> {
  bool isFollowed = false;
  int score = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(20),
              color: Colors.blue,
              child: const CircleAvatar(
                radius: 50,
                // Ensure "assets/" is added and "/" is removed from the start
                backgroundImage: AssetImage("assets/images/about.png"),
              ),
            ),
            const Text(
              "Fatima",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Text(
              "Flutter Developer",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    height: 50,
                    color: Colors.blueAccent,
                    child: const Center(
                      child: Text(
                        "Flex = 2",
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10.0),
                Expanded(
                  flex: 1,
                  child: Container(
                    height: 50,
                    color: Colors.blueGrey,
                    child: const Center(
                      child: Text(
                        "Flex = 1",
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  isFollowed = !isFollowed; // Toggle the follow state
                });
              },
              child: Text(isFollowed ? "Unfollow" : "Follow"),
            ),

            // Task icon button for like and score
            const SizedBox(height: 20.0),

            Card(
              elevation: 5,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color.fromRGBO(255, 82, 82, 1),
                  child: Icon(Icons.favorite, color: Colors.white),
                ),
                title: const Text("Profile Statistics"),
                subtitle: Text("Total Likes: $score"),
                trailing: IconButton(
                  icon: const Icon(Icons.add_circle, color: Colors.blue),
                  onPressed: () {
                    setState(() {
                      score++;
                    });
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
