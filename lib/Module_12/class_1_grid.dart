import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MtweClassOneGrid extends StatelessWidget {
  const MtweClassOneGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Grid'),
      ),
      body:
      // GridView.count(
      //   crossAxisCount: 2,
      //   crossAxisSpacing: 5,
      //   mainAxisSpacing: 5,
      //   children: [
      //     Container(color: Colors.red,),
      //     Container(color: Colors.green,),
      //     Container(color: Colors.blueGrey,),
      //     Container(color: Colors.orange,),
      //
      //   ],
      // ),
      GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 5,
            mainAxisSpacing: 5

          ),
            itemCount: 20,
            itemBuilder: (context,index){
            return
              Card(
                elevation: 20,
                color: Colors.green,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(index.toString(),style: TextStyle(fontSize: 15,color: Colors.white),),
                    Icon(Icons.phone),
                    Text('Add Money')
                  ],
                ),
              );

            },
      ),
    );
  }
}
