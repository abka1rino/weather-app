import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weather_app/models/weatherModel.dart';

class weatherService {
  String baseUrl = 'http://api.weatherapi.com/v1';
  String apiKey = 'bd880184236c45c0a8822650250408';
  Future<weatherModel?> getWeather({required String cityName}) async {
    weatherModel? weather;
    try {
      Uri url =
          Uri.parse('$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=1');
      http.Response response = await http.get(url);
      Map<String, dynamic> data = jsonDecode(response.body);
      weather = weatherModel.jsonData(data);
    } catch (e) {}
    return weather;
  }
}
