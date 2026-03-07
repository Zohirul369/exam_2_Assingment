import 'package:flutter/material.dart';

class CityCard extends StatelessWidget {
  final String Img, CityName;
  const CityCard({
    super.key, required this.Img, required this.CityName,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.network(Img,
          height: 200,
          width: double.infinity,
          fit: BoxFit.cover,

        ),
        Container(
          height: 200,
          color: Colors.black .withOpacity(.40),
        ),
        Positioned(
          top: 100,
          left: 100,
          child: Container(
            decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(10)
            ),
            child: Text(CityName,
              style: TextStyle(
                  fontSize: 15,
                  color: Colors.white
              ),),

          ),
        )
      ],
    );
  }
}