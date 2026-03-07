import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class class2Test extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  const class2Test({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Button Test'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title),
            ElevatedButton(onPressed: onTap, child: Text('Go Back'))
          ],
        ),
      ),
    );
  }
}
