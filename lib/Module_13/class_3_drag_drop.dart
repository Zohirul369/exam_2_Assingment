import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MThirClassThreeDragDrop extends StatelessWidget {
  const MThirClassThreeDragDrop({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> fruits=["Apple", "Orange", "Mango", "Banana"];
    List<String> basket=[];
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('NOT WORK PROPERLY THIS CODE Drag and Drop', style: TextStyle(color: Colors.red, fontSize: 20),)),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 160,
            child: Row(
              children: fruits.map((fruit){
                return Draggable(
                    child: Chip(label: Text(fruit),backgroundColor: Colors.orange,),
                    //drag korar age kemon dekhabe sheta ai jaygay kaj hoy
                    feedback: Material(
                      color: Colors.transparent,
                      child: Chip(label: Text(fruit),backgroundColor: Colors.green,),
                    //drag korar pore drag kora item kemon dekhabe sheta ai jaygay kaj hoy
                    ),
                    childWhenDragging: Opacity(
                      opacity: 0.4,
                      child: Chip(label: Text(fruit)),
                      //drag korar pore orginal data kemon thakbe sheta aijaygay kaj hoy
                    ),
                );
              }).toList(),
            ),
          ),
          SizedBox(height: 40,),

          DragTarget<String>(
            onAcceptWithDetails: (receivedItem){
              basket.add(receivedItem as String);
            },
              builder: (context,cData,rData){
              return Container(
                height: 200,
                width: 400,
                decoration: BoxDecoration(
                  color: Colors.yellow,
                  border: Border.all(width: 3,
                  color: Colors.yellow),
                  borderRadius: BorderRadius.circular(12)
                ),

                child: basket.isEmpty ? Text('Drag and Drop here'):
                Wrap(children: basket.map((item)=>Chip(
                  label: Text(item),
                backgroundColor: Colors.blueGrey,
                )).toList()
                ),
              );
              }),
        ],
      ),
    );
  }
}
