import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: _appBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.yellow.shade500,
        child: Icon(Icons.add, color: Colors.black87),
      ),
    );
  }

  AppBar _appBar() {
    return AppBar(
      title: Center(
        child: Text(
          'TO DO APP',
          style: TextStyle(
            fontSize: 24.0,
            color: Colors.deepPurple,
            fontWeight: FontWeight.bold,
            letterSpacing: 2.0,
            wordSpacing: 5.0,
          ),
        ),
      ),
      backgroundColor: Colors.yellow.shade500,
    );
  }
}
