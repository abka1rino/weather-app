import 'package:flutter/cupertino.dart';
import 'package:weather_app/models/weatherModel.dart';

class weatherProvider extends ChangeNotifier{
  weatherModel? weatherData;
  notifyListeners();
}