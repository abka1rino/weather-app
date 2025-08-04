import 'package:flutter/material.dart';

import '../models/colorCreator.dart';

class NoWeatherBody extends StatelessWidget {
  const NoWeatherBody({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color color = Colors.grey;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
          color,
          lighten(color,.3),
          darken(color,.3),
        ]
            ,
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter
        ),
      ),
      child: Column(
        children: [
          Container(
            height: .8,
            color: Colors.black,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16,vertical: 250),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'there is no weather 😔 start',
                    style: TextStyle(
                      fontSize: 25,
                    ),
                  ),
                  Text(
                    'searching now 🔍',
                    style: TextStyle(
                      fontSize: 30,
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
