import 'package:flutter/material.dart';

const _kPrimary = Color(0xFF7A1435);

class FAQScreen extends StatelessWidget {
  const FAQScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FAQs'),
        backgroundColor: _kPrimary,
      ),
      body: ListView(
        children: const [
          ExpansionTile(
            title: Text('Question 1?', style: TextStyle(color: Colors.white)),
            children: [ListTile(title: Text('Answer to question 1', style: TextStyle(color: Colors.white70)))],
          ),
          ExpansionTile(
            title: Text('Question 2?', style: TextStyle(color: Colors.white)),
            children: [ListTile(title: Text('Answer to question 2', style: TextStyle(color: Colors.white70)))],
          ),
          ExpansionTile(
            title: Text('Question 3?', style: TextStyle(color: Colors.white)),
            children: [ListTile(title: Text('Answer to question 3', style: TextStyle(color: Colors.white70)))],
          ),
        ],
      ),
    );
  }
}
