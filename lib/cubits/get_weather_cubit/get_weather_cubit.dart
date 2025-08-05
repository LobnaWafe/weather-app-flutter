import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/models/model.dart';
import 'package:weather_app/services/weather_services.dart';

class GetWeatherCubit extends Cubit<WeatherStates>{
  GetWeatherCubit():super(NoWeatherState());
  WeatherModel? weatherModel;
  getWeatherCubit({required String cityName}) async{
   try {
  WeatherServices weatherOb = WeatherServices(dio: Dio());
           weatherModel  =await weatherOb.getWeather(cityName: cityName);    
          log(weatherModel!=null ?weatherModel!.cityName : "null");  
          emit(WeatherLoadedState());
}  catch (e) {
  emit(WeatherFailuerState());
}
           
  }
}