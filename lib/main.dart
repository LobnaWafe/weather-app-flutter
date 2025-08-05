import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/models/model.dart';
import 'package:weather_app/views/home_view.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: Builder(
        builder: (context) => BlocBuilder<GetWeatherCubit, WeatherStates>(
          builder: (context, state) {
            return MaterialApp(
              theme: ThemeData(
                primarySwatch: getWeatherColor(
                  BlocProvider.of<GetWeatherCubit>(
                    context,
                  ).weatherModel?.weatherCondition,
                ),
                appBarTheme: AppBarTheme(
                  backgroundColor: getWeatherColor(
                    BlocProvider.of<GetWeatherCubit>(
                      context,
                    ).weatherModel?.weatherCondition,
                  ),
                  foregroundColor: Colors.white,
                  elevation: 0,
                ),
              ),
              debugShowCheckedModeBanner: false,
              home: HomeView(),
            );
          },
        ),
      ),
    );
  }
}

MaterialColor getWeatherColor(String? condition) {
  if (condition == null)
    return Colors.blue;
  else {
    condition = condition.toLowerCase();
    if (_isSunny(condition)) {
      return Colors.orange;
    } else if (_isCloudy(condition)) {
      return Colors.blueGrey;
    } else if (_isRainy(condition)) {
      return Colors.blue;
    } else if (_isSnowy(condition)) {
      return Colors.lightBlue;
    } else if (_isThunder(condition)) {
      return Colors.deepPurple;
    } else if (_isFoggy(condition)) {
      return Colors.grey;
    } else {
      return Colors.teal; // افتراضي
    }
  }
}

bool _isSunny(String condition) {
  return condition.contains("sun") || condition.contains("clear");
}

bool _isCloudy(String condition) {
  return condition.contains("cloud") || condition.contains("overcast");
}

bool _isRainy(String condition) {
  return condition.contains("rain") ||
      condition.contains("drizzle") ||
      condition.contains("shower");
}

bool _isSnowy(String condition) {
  return condition.contains("snow") ||
      condition.contains("sleet") ||
      condition.contains("blizzard") ||
      condition.contains("ice pellet");
}

bool _isThunder(String condition) {
  return condition.contains("thunder");
}

bool _isFoggy(String condition) {
  return condition.contains("fog") || condition.contains("mist");
}
