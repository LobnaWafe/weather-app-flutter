import 'dart:developer' show log;

import 'package:dio/dio.dart';
import 'package:weather_app/models/model.dart';

class WeatherServices {

  final Dio dio;
  final String baseUrl="https://api.weatherapi.com/v1";
  final String apiKey="4dcea81423e84d2abc5172214252707";

  WeatherServices({required this.dio});
  
 Future<WeatherModel> getWeather({required String cityName}) async{
    try {
  Response response = await dio.get("$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=1");
  WeatherModel weather = WeatherModel.fromJson(response.data);
  return weather;
} on DioException catch (e) {
  final String errorMessage = e.response?.data["error"]["message"]?? "Oop there is an error";
  throw Exception(errorMessage);
} catch(e){
  log(e.toString());
  throw Exception("Oop there is an error , try later");
}
  }
  
}
