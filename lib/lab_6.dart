import 'package:flutter/material.dart';

class Lab6 extends StatefulWidget {
  @override
  State<Lab6> createState() => _Lab6State();
}

class _Lab6State extends State<Lab6> {
  bool isdark = false;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // ternary operator
      theme: isdark ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(
          title: Text("Flutter Themes"),
          backgroundColor: Colors.lightBlueAccent,
          centerTitle: true,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 20.0),
              child: IconButton(
                icon: Icon(isdark ? Icons.dark_mode : Icons.light_mode),

                onPressed: () {
                  setState(() {
                    isdark = !isdark;
                  });
                },
              ),
            ),
          ],
        ),
        body: Container(
          color: isdark ? Colors.black : Colors.white,
          child: Center(
            child: Text(
              "Flutter",
              style: TextStyle(
                fontSize: 22,
                color: isdark ? Colors.white : Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
