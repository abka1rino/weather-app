import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/Providers/weatherProvider.dart';
import 'package:weather_app/models/weatherModel.dart';
import 'package:weather_app/views/home_view.dart';

import 'models/colorCreator.dart';
void main() {
  runApp(ChangeNotifierProvider(
      create: (context) =>weatherProvider(),
      child: WeatherApp()));
}

class WeatherApp extends StatelessWidget {
  WeatherApp({Key? key}) : super(key: key);
  VoidCallback? updateUi;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          color:Colors.grey,
          elevation: 10,
        )
      ),
      debugShowCheckedModeBanner: false,
      home: HomeView(),
    );
  }
}
void updateUi(){

}

