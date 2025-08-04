import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/models/weatherModel.dart';
import 'package:weather_app/views/SearchPage.dart';
import 'package:weather_app/widgets/no_weather_body.dart';
import 'package:weather_app/widgets/weather_info_body.dart';

import '../Providers/weatherProvider.dart';
class HomeView extends StatefulWidget {
  HomeView({Key? key}) : super(key: key);
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {

  void updateUi(){
    setState(() {

    });
  }

  @override
  Widget build(BuildContext context) {
    weatherModel? weather =
        Provider.of<weatherProvider>(context, listen: false).weatherData;
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SearchPage(
                    updateUi: updateUi,
                  ),
                ),
              );
            },
            icon: const Icon(Icons.search),
          ),
        ],
        title: const Text('Weather App'),
      ),
      backgroundColor: weather == null ?Colors.white70:weather!.getWeatherColor(),
      body: weather == null ?const NoWeatherBody():WeatherInfoBody(),
    );
  }
}
