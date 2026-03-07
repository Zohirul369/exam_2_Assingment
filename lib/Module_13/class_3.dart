import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MThirClassThree extends StatelessWidget {
  const MThirClassThree({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String,String>> cartItems =[
      {
        'img':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSe4OzPMUZFtQ-TJxNf5k37h07WhwkJjgkezQ&s',
        'name': 'Mango    '
      },
      {
        'img':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSw8nkHIJ_Afl3NucWPcGnnqP4XG5FCsc3mZg&s',
        'name': 'Banana'
      },
      {
        'img':'https://upload.wikimedia.org/wikipedia/commons/thumb/1/15/Red_Apple.jpg/960px-Red_Apple.jpg',
        'name': 'Apple'
      },
      {
        'img':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZbB_doR9LVg_xVbDXOOZc3TNbgNCEIzLLKw&s',
        'name': 'Orange'
      }
      ];
    return Scaffold(
      appBar: AppBar(
        title: Text('Shopping Cart'),
      ),
      body: ListView.builder(
        itemCount: cartItems.length,
        itemBuilder: (context,index){
          final items=cartItems[index];
          return Dismissible(
            //Use for items delete
            key: Key(items['name']!),
            //dismissible requirement key,OnDismissed
            // onDismissed: (direction){
            //   cartItems.removeAt(index);
            // },
            confirmDismiss: (direction) async{
              if(direction == DismissDirection.endToStart){
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${items["name"]} QTY Increased")));
              }
              else if(direction == DismissDirection.startToEnd){
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${items["name"]} Remove from cart ")));

              }
            },
            background: Container(
              //padding: EdgeInsets.symmetric(horizontal: 500),
              color: Colors.red,
              child: Icon(Icons.delete, color: Colors.white,),
            ),
            secondaryBackground: Container(
              color: Colors.green,
              child: Icon(Icons.add, color: Colors.white,),
            ),
            child: Card(
              child: ListTile(
                title: Text(items['name']!),
                leading: Image.network("${items['img']}"),
                trailing: Text('QTY:2', style: TextStyle(fontSize: 13),),
              ),
            ),
          );

          }),
    );
  }
}
