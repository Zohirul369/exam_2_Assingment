import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'class_1.dart';
import 'class_2_test.dart';

class MFourteenClassTwo extends StatefulWidget {
  const MFourteenClassTwo({super.key});

  @override
  State<MFourteenClassTwo> createState() => _MFourteenClassTwoState();
}

class _MFourteenClassTwoState extends State<MFourteenClassTwo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Button'),
      ),
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: (){
              Navigator.push(context,MaterialPageRoute(builder: (context)=>MFourteenClassOne()));
            }, child: Text('Toggle Page')),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              Navigator.push(context,MaterialPageRoute(builder: (context)=>class2Test(title: 'This is test value', onTap: () {
                print('OnTap');
              },)));
            }, child: Text('Test Page')),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              Navigator.pushNamed(context, '/logIn');
            }, child: Text('LogIn Page'))
          ],
        ),
      ),
    );
  }
}
