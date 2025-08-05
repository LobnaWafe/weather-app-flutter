import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/views/search_view.dart';
import 'package:weather_app/widgets/no_weather_body.dart';
import 'package:weather_app/widgets/weather_info_body.dart';

import 'package:weather_app/shared_data.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
        actions: [
          IconButton(onPressed: (){
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context){
                return SearchView();
              }),
            );
          }, icon: Icon(Icons.search),),
        ],
      ),
      body:BlocBuilder<GetWeatherCubit,WeatherStates>(
        builder: (context,state){
       if(state is WeatherLoadedState) return WeatherInfoBody();
       else if(state is NoWeatherState) return NoWeatherBody();
       else return Text("Oops! there is an error");
      }
      ,
      ),
    );
  }
}
