import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MFourteenClassOne extends StatefulWidget {
  const MFourteenClassOne({super.key});

  @override
  State<MFourteenClassOne> createState() => _MFourteenClassOneState();
}

class _MFourteenClassOneState extends State<MFourteenClassOne> {
  int number = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter App'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text("$number",style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
            Container(
              height: 30,
              width: 200,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(onPressed: (){
                    setState(() {
                      number++;
                    });
                  }, child: Text('+', style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)),
                  ElevatedButton(onPressed: (){
                    if(number != 0){
                      setState(() {
                        number--;
                      });
                    }

                  }, child: Text('-', style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),))
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
