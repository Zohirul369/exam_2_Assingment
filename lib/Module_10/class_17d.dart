import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  const Button({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: Colors.indigoAccent,
        title: Text("app bar" , style: TextStyle(color: Colors.white ),),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)
                )
              ),
                onPressed: (){
              print("Clicked");
            }, child: Text("Submit")),
            SizedBox(
              height: 10,
            ),
            SizedBox(
              height: 30,
              width: double.infinity,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)
                      )
                  ),
                  onPressed: (){
                    print("Clicked");
                  }, child: Text("Submit")),
            ),
            OutlinedButton(onPressed: (){}, child: Text("Outline ")),
            TextButton(onPressed: (){}, child:Text("See More")),
            IconButton(onPressed: (){
              print("Delete complete.");
            }, icon: Icon(Icons.delete, size: 40,color: Colors.red,)),
            Icon(
               Icons.phone,
              size: 35,
              color: Colors.green,
                ),
            GestureDetector(
              onTap: (){
                print("Tap");
              },
              child: Text("This is gesture Detector"),
            )
          ],
        ),
      ),
    );
  }
}
