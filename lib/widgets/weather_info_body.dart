import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/colorCreator.dart';
import '../models/weatherModel.dart';
import '../Providers/weatherProvider.dart';

class WeatherInfoBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    weatherModel? weather =
        Provider.of<weatherProvider>(context, listen: false).weatherData;
    Color color = weather!.getWeatherColor();
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
          color,
          lighten(color,.4),
          darken(color,.4),
        ],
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
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 180),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  weather!.cityName,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 32,
                  ),
                ),
                Text(
                  'updated at  ${weather!.date.substring(11)}',
                  style: TextStyle(
                    fontSize: 24,
                  ),
                ),
                const SizedBox(
                  height: 32,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.network(
                      'https:${weather!.weatherStateIcon}',
                    ),
                    Text(
                      '${weather!.temp}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 32,
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          'Maxtemp: ${weather!.maxTemp}',
                          style: TextStyle(
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          'Mintemp: ${weather!.minTemp}',
                          style: TextStyle(
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(
                  height: 32,
                ),
                Text(
                  weather!.weatherStateName,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 32,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
