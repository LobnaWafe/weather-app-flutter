class WeatherModel{
  final String cityName;
  final double temp;
  final double maxTemp;
  final double mintemp;
  final String image;
  final String weatherCondition;
  final DateTime date;

  WeatherModel({required this.cityName,required this.temp,required this.maxTemp,
  required this.mintemp,required this.image,required this.weatherCondition,required this.date});

  factory WeatherModel.fromJson(json){
    return WeatherModel(cityName: json["location"]["name"], temp:json["forecast"]["forecastday"][0]["day"]["avgtemp_c"] , maxTemp: json["forecast"]["forecastday"][0]["day"]["maxtemp_c"],
     mintemp: json["forecast"]["forecastday"][0]["day"]["mintemp_c"], image: json["forecast"]["forecastday"][0]["day"]["condition"]["icon"],
      weatherCondition:json["forecast"]["forecastday"][0]["day"]["condition"]["text"],
      date: DateTime.parse(json["current"]["last_updated"]) );
  }

}