import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;

import '../models/weather_data.dart';
import '../models/weather_data_current.dart';
import '../models/weather_data_daily.dart';
import '../models/weather_data_hourly.dart';


class FetchWeatherAPI {
  WeatherData? weatherData;

  // Processing the data from response > toJSON
  Future<WeatherData> processData(lat, lon) async {
    String url = "http://api.openweathermap.org/data/2.5/onecall?lat=$lat&lon=$lon&exclude=minutely&appid=2661803dc7b42895e2c22a872f0e09b2";
    
    var response = await http.get(Uri.parse(url));
    
    var jsonString = jsonDecode(response.body);
    
    print(jsonString.toString());
    
    weatherData = WeatherData(
        WeatherDataCurrent.fromJson(jsonString),
        WeatherDataHourly.fromJson(jsonString),
        WeatherDataDaily.fromJson(jsonString));

    return weatherData!;
  }
}


void main(List<String> args) {
  FetchWeatherAPI fetchWeatherAPI = FetchWeatherAPI();
  fetchWeatherAPI.processData(args[0], args[1]);
}