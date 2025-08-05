import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/models/model.dart';

import 'package:weather_app/services/weather_services.dart';

import 'package:weather_app/shared_data.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search City"),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: TextField(
            onSubmitted: (value) async{
          //     WeatherServices weatherOb = WeatherServices(dio: Dio());
          //  WeatherModel weatherModel  =await weatherOb.getWeather(cityName: value);    
          //  log(weatherModel!=null ?weatherModel!.cityName : "null");  
          BlocProvider.of<GetWeatherCubit>(context).getWeatherCubit(cityName: value);
            Navigator.of(context).pop();
               
               
             }
            ,
            decoration: InputDecoration(
              labelText: "Search",
              contentPadding: EdgeInsets.symmetric(vertical: 28,horizontal: 16),
              suffixIcon: Icon(Icons.search),
              
              hintText: "Enter City name",
              hintStyle: TextStyle(color: Colors.grey),
              
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.blueAccent)
              )
            ),
          ),
        ),
      ),
    );
  }
}

