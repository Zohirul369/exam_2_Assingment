import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MThirClassFour extends StatefulWidget {
  const MThirClassFour({super.key});

  @override
  State<MThirClassFour> createState() => _MThirClassFourState();
}

class _MThirClassFourState extends State<MThirClassFour> {
  bool selected= false;
  bool showMgs = false;
  bool isLogin = false;
  bool showPannel = false;
  int cartCount = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Animation'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            GestureDetector(
              onTap: (){
                setState(() {
                  selected = !selected;
                });
              },
              child: AnimatedContainer(
                  duration: Duration(milliseconds: 400),
                  height: selected ? 150 : 110,
                  decoration: BoxDecoration(
                      color: selected ? Colors.green : Colors.grey,
                      borderRadius: BorderRadius.circular(12), ),
                  alignment: Alignment.center,
                  child: Text('Product Cart'),),
            ),
            SizedBox(height: 20,),
            Divider(),
            ElevatedButton(onPressed: (){
              setState(() {
                showMgs = !showMgs;
              });
              Future.delayed(Duration(seconds: 3),(){
                //mgs 3 sec pore vanish hoye jabe
                setState(() {
                  showMgs = false;
                });
              });
            }, child: Text('Add to cart')
              // add to cart lekha kemon hobe sheta ai jagay control kora jay
            ),
        
        
            AnimatedOpacity(
                opacity: showMgs ? 1 : 0,
                duration: Duration(milliseconds: 3000),
              child: Text('Added to cart'),
            ),
        
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Cart '),
                
                AnimatedSwitcher(
                    duration: Duration(milliseconds: 300),
                    child: Text("$cartCount",style: TextStyle(fontSize: 20),),
                    key: ValueKey(cartCount),),
        
                IconButton(onPressed: (){
                  setState(() {
                    cartCount++;
                  });
                }, icon: Icon(Icons.add))
              ],
            ),
        
            SizedBox(
              height: 150,
              child: AnimatedAlign(
                  alignment: isLogin ? Alignment.topCenter : Alignment.bottomCenter,
                  duration: Duration(milliseconds: 700),
              child: CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage('https://media.istockphoto.com/id/814423752/photo/eye-of-model-with-col'
                    'orful-art-make-up-close-up.jpg?s=612x612&w=0&k=20&c=l15OdMWjgCKycMMShP8UK94ELVlEGvt7GmB_esHWPYE='),
              ),
              ),
            ),
            ElevatedButton(onPressed: (){
              setState(() {
                isLogin = !isLogin;
              });
        
            }, child: Text("Click for Eye move")),
            // SizedBox(
            //   height: 10,
            // ),
            SizedBox(
              height: 300,
              width: double.infinity,
              child: Stack(
                
                children: [

                  Align(
                    alignment: Alignment.center,
                    child: ElevatedButton(onPressed: (){
                        setState(() {
                          showPannel = true;
                        });
                        Future.delayed(Duration(seconds: 5),(){
                          setState(() {
                            showPannel=false;
                          });
                        });
                    }, child: Text('Toggle Bottom ')),
                  ),
                  AnimatedPositioned(
                    duration: Duration(milliseconds: 600),
                    bottom: showPannel ? 0: -120 ,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 120,
                      color: Colors.greenAccent,
                      alignment: Alignment.center,
                      child: Text("Bottom Pannel"),
                    ),
                  )
                ],
              ),
            )
            
          ],
        ),
      ),

    );
  }
}
