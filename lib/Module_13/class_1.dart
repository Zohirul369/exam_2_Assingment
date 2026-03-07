import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_14/Module_13/widget/city_card.dart';

class MThirClassOne extends StatelessWidget {
  const MThirClassOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Stack'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CityCard(Img: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTT3-hMXt6ZE-aQ0cjGAvNtgbHbF9gK4oN_3g&s', CityName: 'Dhaka',),
          CityCard(Img: 'https://tbbd-flight.s3.ap-southeast-1.amazonaws.com/blogv5g2I8z1KrW8K8lNlkXSGK942UMfcuY4.png', CityName: 'Coxs Bazer',),
        ],
      ),
    );
  }
}


