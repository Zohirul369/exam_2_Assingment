import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MtweClassOne extends StatelessWidget {
  const MtweClassOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('this is title'),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                children: [
                  Container(
                    color: Colors.lightBlue,
                    height: 100,
                    width: 100,
        
                  ),
                  Positioned(
                    top: 30,
                    left: 30,
                    child: Container(
                      color: Colors.white,
                      width: 50,
                      height: 50,
        
                    ),
                  ),
                ],
              ),
        
              SizedBox(
                height: 10,
              ),
              Stack(
                children: [
                  Image.network('https://cloudinary-marketing-res.cloudinary.com/image/upload/w_1300/q_auto/f_auto/hiking_dog_mountain',
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
        
                  ),
                  Container(
                    height: 200,
                    color: Colors.black .withOpacity(.40),
                  ),
                  Row(
                    children: [
                      Positioned(
                        top: 30,
                        left: 30,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(10)
                          ),
                          child: Text('Best Deal',
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.white
                          ),),
        
                        ),
                      ),
                      Spacer(),
                      IconButton(onPressed: (){}, icon: Icon(Icons.favorite_border,color: Colors.red,))
                    ],
                  )
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Stack(
                children: [
                  Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-8Ne4j_5gRNNikzu_KZRIyzSihAQ74KAbiQ&s',
                    height: 300,
                    width: double.infinity,
                    fit: BoxFit.cover,
        
                  ),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    right: 20,
                    child: ElevatedButton(onPressed: (){}, child: Text('Book Now'))
                  )
                ],
              )
        
        
            ],
          ),
        ),
      ),
    );
  }
}
