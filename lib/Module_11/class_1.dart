//import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ClassOne extends StatelessWidget {
  const ClassOne({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController phoneEditingController =TextEditingController();
    TextEditingController passwordEditingController =TextEditingController();

    return Scaffold(
      body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                TextField(
                  controller: phoneEditingController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: "Enter your Number",
                    hintStyle: TextStyle(
                      fontSize: 20
                    ),
                    labelText: 'Phone Number',
                    labelStyle: TextStyle(
                        fontSize: 15
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50)
                    ),
                    prefix: Icon(Icons.phone)

                  ),
                  ),
                SizedBox( height: 20),
                TextField(
                  controller: passwordEditingController,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Enter your Password",
                    hintStyle: TextStyle(
                      fontSize: 20
                    ),
                    labelText: 'Password',
                    labelStyle: TextStyle(
                        fontSize: 15
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50)
                    ),
                    prefix: Icon(Icons.lock),
                    suffix: Icon(Icons.remove_red_eye)

                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                SizedBox(
                  height: 40,
                  width: 100,
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white
                      ),
                      onPressed: (){
                        if(phoneEditingController.text.isEmpty){
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Please Enter Phone number"))
                          );
                        }
                        else if(phoneEditingController.text.length != 11){
                          ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Please Enter correct Phone number"))
                          );
                        }
                        else if(passwordEditingController.text.isEmpty){
                          ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Please Enter Password"))
                          );
                        }
                      }, child: Text("Submit")),
                ),
                SizedBox(
                  height: 10,
                ),

                Container(
                  height: 100,
                  width: 300,
                  decoration: BoxDecoration(
                      color:Colors.green,
                      borderRadius: BorderRadius.circular(10)
                  ),

                  child: Text("This is container"),
                ),


              ],
            ),
          ),
      )
    );
  }
}
