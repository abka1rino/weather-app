import 'dart:ui';

import 'package:flutter/material.dart';

class weatherModel {
  String cityName;
  String date;
  double temp;
  double maxTemp;
  double minTemp;
  String weatherStateName;
  String weatherStateIcon;
  int code;
  weatherModel({required this.cityName,required this.date,
    required this.temp,
    required this.maxTemp,
    required this.minTemp,
    required this.weatherStateName,
    required this.weatherStateIcon,
    required this.code,
  });

  factory weatherModel.jsonData(dynamic data) {
    var jsonData = data['forecast']['forecastday'][0]['day'];
    return weatherModel(
        cityName: data['location']['name'],
        date: data['current']['last_updated'],
        temp: jsonData['avgtemp_c'],
        maxTemp: jsonData['maxtemp_c'],
        minTemp: jsonData['mintemp_c'],
        weatherStateName: jsonData['condition']['text'],
        weatherStateIcon: jsonData['condition']['icon'],
        code: jsonData['condition']['code']);
  }

  Color getWeatherColor() {
    // Customize the color palette to your design
    switch (code) {
    // ☀️ Clear / Sunny
      case 1000:
        return Colors.orangeAccent;

    // 🌤️ Partly Cloudy
      case 1003:
        return Colors.yellow.shade700;

    // ☁️ Cloudy / Overcast
      case 1006:
      case 1009:
        return Colors.blueGrey;

    // 🌫️ Mist / Fog / Haze
      case 1030:
      case 1135:
      case 1147:
        return Colors.grey;

    // 🌧️ Rain-related
      case 1063:
      case 1150:
      case 1153:
      case 1180:
      case 1183:
      case 1186:
      case 1189:
      case 1192:
      case 1195:
      case 1240:
      case 1243:
      case 1246:
      case 1273:
      case 1276:
        return Colors.lightBlue;

    // 🌨️ Snow-related
      case 1066:
      case 1210:
      case 1213:
      case 1216:
      case 1219:
      case 1222:
      case 1225:
      case 1255:
      case 1258:
      case 1279:
      case 1282:
        return Colors.white;

    // 🧊 Ice / Sleet / Freezing Rain
      case 1069:
      case 1072:
      case 1168:
      case 1171:
      case 1198:
      case 1201:
      case 1204:
      case 1207:
      case 1249:
      case 1252:
      case 1261:
      case 1264:
      case 1237:
      case 350:
        return Colors.cyan;

    // ⚡ Thunder
      case 1087:
      case 1273:
      case 1276:
      case 1279:
      case 1282:
      case 386:
      case 389:
      case 392:
      case 395:
        return Colors.deepPurple;

    // ❄️ Blizzard / Snow Storm
      case 1114:
      case 1117:
        return Colors.indigo;

      default:
        return Colors.grey.shade400; // fallback color
    }
  }


}