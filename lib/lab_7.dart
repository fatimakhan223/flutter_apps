import 'package:flutter/material.dart';
import 'dart:math';

class Lab7 extends StatefulWidget {
  const Lab7({super.key}); // Added const constructor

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
    // REMOVED: MaterialApp from here. Just return the Scaffold or a Widget.
    return Scaffold(
      appBar: AppBar(title: const Text("Lab 7 - Gestures")),
      body: Center(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center, // Centers the column vertically
          children: [
            GestureDetector(
              // On Single Tap: Change Color
              onTap: () {
                setState(() {
                  boxcolor = getRandomColor();
                });
              },

              // On Double Tap: Toggle Circle/Square
              onDoubleTap: () {
                setState(() {
                  borderRadius = (borderRadius == 0) ? 100 : 0;
                });
              },

              // On Long Press: Reset everything
              onLongPress: () {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text("Resetting...")));
                setState(() {
                  borderRadius = 0;
                  boxcolor = Colors.lightBlueAccent;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(
                  milliseconds: 300,
                ), // Added smooth animation
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(borderRadius),
                  color: boxcolor,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text("Tap: Color | Double Tap: Shape | Long Press: Reset"),
          ],
        ),
      ),
    );
  }
}
