import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'class_1.dart';

class MEleClass_2 extends StatelessWidget {
  const MEleClass_2({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController textEditingController = TextEditingController();
    TextEditingController passwordEditingController = TextEditingController();
    final _formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(
        title: Text('LogIn page'),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Center(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Text('Welcome to Login',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 20
                  ),),
                Image.network('https://upload.wikimedia.org/wikipedia/commons/thumb/e/e1/Logo_of_YouTube_%282015-2017%29.svg/960px-Logo_of_YouTube_%282015-2017%29.svg.png',
                  height: 50,
                  width: 50,),
                Image.asset('asset/youtube.png',height: 50,width: 50,),

                TextFormField(
                  controller: textEditingController,
                  decoration: InputDecoration(
                      hintText: "Phone Number",
                      border: OutlineInputBorder()
                  ),
                  validator: (value){
                    if(value==null || value.isEmpty){
                      return "Please Enter Your Phone Number";
                    }
                    else if(value.length !=11){
                      return "Please Enter Correct Phone Number";
                    }
                    else{
                      return null;
                    }
                  },
                ),
                SizedBox(height: 10,),
                TextFormField(
                  controller: passwordEditingController,
                  obscureText: true,
                  decoration: InputDecoration(
                      hintText: "Password",
                      border: OutlineInputBorder()
                  ),
                  validator: (value){
                    if(value==null || value.isEmpty){
                      return "Please Enter Password";
                    }
                    else if(value.length <6){
                      return "Please Enter at lest 6 digit";
                    }
                    else{
                      return null;
                    }
                  },
                ),
                SizedBox(height: 10,),
                SizedBox(
                  height: 30,
                  width: 100,
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white
                      ),
                      onPressed: (){
                        if(_formKey.currentState!.validate()){
                          Navigator.push(context,MaterialPageRoute(builder: (context)=>ClassOne()));
                          //Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>ClassOne()));
                        }
                      }, child: Text('LogIn')),
                ),
                SizedBox(
                  height: 10,
                ),

                Stack(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.green,
                      radius: 50,
                    ),

                    Positioned(
                      right: 5,
                      top: 5,
                      child: CircleAvatar(

                        radius: 45,
                        backgroundImage: NetworkImage('https://static.vecteezy.com/system/resources/thumbnails/005/346/410/small/close-up-portrait-of-smiling-handsome-young-caucasian-man-face-looking-at-camera-on-isolated-light-gray-studio-background-photo.jpg'),
                      ),
                    ),
                    Positioned(
                      top: 15,
                      right: 70,
                      child: Container(
                        height: 10,
                        width: 10,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.green
                        ),

                      ),
                    )

                  ],
                )

              ],
            ),
          ),

        ),
      ),
    );
  }
}
