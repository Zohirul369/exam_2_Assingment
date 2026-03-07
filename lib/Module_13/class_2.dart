import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MThirClassTwo extends StatelessWidget {
  const MThirClassTwo({super.key});

  @override
  Widget build(BuildContext context) {
    void showAlertDialog(){
      showDialog(context: context, builder: (context)=>AlertDialog(
        backgroundColor: Colors.greenAccent,
        icon: Icon(Icons.delete),
        title: Text('This is title'),
        content: Text('Are you sure!'),
        actions: [
          TextButton(onPressed: (){}, child: Text('Yes')),
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text('No'))
        ],
      ));
    }
    void showSimpoleDialog(){
      showDialog(context: context, builder: (context)=>SimpleDialog(
        title: Text('Simple Dialog'),
        children: [
         //Do any thing
         Text('This is simple Dialog')
        ],
      ));
    }
    return Scaffold(
      appBar: AppBar(
        title: Text('Alert'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: (){
              showAlertDialog();
            }, child: Text('AlertDialog')),
            ElevatedButton(onPressed: (){
              showSimpoleDialog();
            }, child: Text('Simple Dialog'))
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){}, child: Text('Add'),),
    );
  }
}
