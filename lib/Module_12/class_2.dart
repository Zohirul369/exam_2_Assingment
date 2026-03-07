import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MtweClassTwo extends StatelessWidget {
  const MtweClassTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('List'),
      ),
      body: Column(
        //mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Container(
            width: 100,
            height: 10,
            color: Colors.greenAccent,
          ),

          Expanded(
            child: SizedBox(
              width: double.infinity,
              child: ListView.builder(
                itemCount: 20,
                itemBuilder: (context,index){
                  return Card(
                    child: ListTile(
                      leading: Icon(Icons.phone, color: Colors.green,),
                      trailing: Icon(Icons.delete,color: Colors.red,),
                      title: Text('Zohirul'),
                      subtitle: Text('01947937424'),
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          SizedBox(
            height: 100,
            width: double.infinity,
            child: ListView.builder(
              itemCount: 20,
              itemBuilder: (context,index){
                return Card(
                  child: ListTile(
                    leading: Icon(Icons.phone, color: Colors.green,),
                    trailing: Icon(Icons.delete,color: Colors.red,),
                    title: Text('Zohirul'),
                    subtitle: Text('01947937424'),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
