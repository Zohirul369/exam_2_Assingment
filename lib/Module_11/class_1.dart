//import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ClassOne extends StatelessWidget {
  const ClassOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                TextField(
                  decoration: InputDecoration(
                    hintText: "Enter your Number",
                    hintStyle: TextStyle(
                      fontSize: 20
                    ),
                    labelText: 'Phone Number',
                      labelStyle: TextStyle(
                        fontSize: 15
                      ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50)
                    ),
                    prefix: Icon(Icons.phone)

                  ),
                )
              ],
            ),
          ),
      )
    );
  }
}
