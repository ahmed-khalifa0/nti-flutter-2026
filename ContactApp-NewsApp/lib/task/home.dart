import 'package:flutter/material.dart';
import 'page1.dart';
import 'page2.dart';
import 'page3.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  Widget buildButton(BuildContext context, String title, Color color, Widget page) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );

        },
        child: Container(
          width: 220,
          padding: const EdgeInsets.symmetric(vertical: 16),
          alignment: Alignment.center,
          child: Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             buildButton(context, 'Page 1', Colors.black, const Page1()),
            const SizedBox(height: 16),
            buildButton(context, 'Page 2', Colors.blue, const Page2()),
            const SizedBox(height: 16),
            buildButton(context, 'Page 3', Colors.green, const Page3()),
          ],
        ),
      ),
    );
  }
}