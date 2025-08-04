import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/models/weatherModel.dart';
import '../Providers/weatherProvider.dart';import '../models/colorCreator.dart';



import '../services/weather_service.dart';

class SearchPage extends StatelessWidget {
  String?cityName;
  VoidCallback? updateUi;
  SearchPage({this.updateUi});
  @override
  Widget build(BuildContext context) {
    Color color = Colors.grey;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search a City'),
      ),
      backgroundColor: color,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [
            color,
            lighten(color,3),
            darken(color,.3),
          ]
              ,
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 18, right: 18, top: 250),
              child: TextField(
                onChanged: (data){
                  cityName = data;
                },
                onSubmitted: (data) async{
                  cityName = data;
                  weatherService service = weatherService();
                  weatherModel? weather = await service.getWeather(cityName: cityName!);
                  Provider.of<weatherProvider>(context,listen: false).weatherData = weather;
                  updateUi!();
                  Navigator.pop(context,updateUi);
                },
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
                  labelText: 'Search',
                  hintText: 'Enter a city',
                  suffixIcon: IconButton(
                    onPressed: () {},
                    icon: GestureDetector(
                        onTap: () async
                        {
                          weatherService service = weatherService();
                          weatherModel? weather = await service.getWeather(cityName: cityName!);
                          Provider.of<weatherProvider>(context,listen: false).weatherData = weather;
                          updateUi!();
                          Navigator.pop(context);
                        }
                        ,child:
                    const Icon(Icons.search)),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
