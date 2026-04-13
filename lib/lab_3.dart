import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Task1());
  }
}

class Task1 extends StatelessWidget {
  const Task1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile page"),
        backgroundColor: Colors.deepPurple,
        actions: [
          Padding(
            padding: (EdgeInsets.only(right: 20)),
            child: CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage("images/profile.png"),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Card(
                elevation: 8,
                color: Colors.deepPurple,
                child: SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.favorite, size: 30, color: Colors.white),
                      Icon(Icons.share, size: 30, color: Colors.white),
                      Icon(Icons.download, size: 30, color: Colors.white),
                    ],
                  ),
                ),
              ),
              Card(
                elevation: 6,
                color: Colors.amber,
                child: SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.home, size: 30, color: Colors.white),
                      Icon(Icons.search, size: 30, color: Colors.white),
                      Icon(Icons.settings, size: 30, color: Colors.white),
                    ],
                  ),
                ),
              ),
              Card(
                elevation: 5,
                color: Colors.green,
                child: SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.phone, size: 30, color: Colors.white),
                      Icon(Icons.message, size: 30, color: Colors.white),
                      Icon(Icons.email, size: 30, color: Colors.white),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),
              Text("Task2"),
              Divider(color: Colors.grey, thickness: 2, height: 10),

              Container(
                padding: EdgeInsets.all(20),
                margin: EdgeInsets.symmetric(vertical: 50, horizontal: 20),
                color: Colors.blue,
              ),
              Text("Symmetric margin"),
              Container(
                margin: EdgeInsets.symmetric(vertical: 50, horizontal: 10),
                color: Colors.orange,
                height: 20,
              ),
              SizedBox(height: 20),
              Text("only leftside margin"),
              Container(
                margin: EdgeInsets.only(left: 10),
                color: Colors.purple,
                height: 20,
              ),
              SizedBox(height: 20),
              Divider(color: Colors.grey, thickness: 2, height: 10),
              Text("Task3"),

              CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(
                  "https://tse3.mm.bing.net/th/id/OIP.Ukq-bhi6C21PJZ2MkOyn6AHaEJ?pid=Api&P=0&h=220",
                ),
              ),
              SizedBox(height: 20),
              Text("Task4"),
              Divider(height: 10, color: Colors.grey, thickness: 2),
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue,
                    child: Icon(
                      Icons.person,
                      color: Colors.white,
                    ), // Leading Icon
                  ),
                  title: Text("Contact Name: Ahmed"), // Title
                  subtitle: Text("Reg No: NTU-2023-123"), // Subtitle
                ),
              ),

              SizedBox(height: 20),
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListTile(
                  leading: Icon(
                    Icons.account_circle,
                    size: 40,
                    color: Colors.teal,
                  ),
                  title: Text("Contact Name: Fatima Waseem"),
                  subtitle: Text("Reg No: NTU-2023-456"),
                  trailing: Icon(Icons.call, color: Colors.green),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
