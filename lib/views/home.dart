import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          Image.asset(
            'images/logo.png',
            width: 60.0,
            height: 60.0,
            fit: BoxFit.contain,
          ),

          const SizedBox(width: 12.0),

          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Text(
                'STARS',

                style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.0,
                    color: Colors.black
                ),
              ),

              const Text(
                'Student Tracking At Risk System',

                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.normal,
                    letterSpacing: 1.5,
                    color: Colors.black
                ),
              )
            ],
          )
        ],
      ),
    );
  }
  
}