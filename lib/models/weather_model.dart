class WeatherModel {
  final String name;
  final DateTime last_updated;
  final double temp_c;
  final double maxtemp_c;
  final double mintemp_c;
  final String condition_text;
  final String? condition_icon;

  WeatherModel(
      {required this.name,
      required this.last_updated,
      required this.temp_c,
      required this.maxtemp_c,
      required this.mintemp_c,
      required this.condition_text,
      this.condition_icon});

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      name: json['location']['name'],
      last_updated: DateTime.parse(json['location']['localtime']),
      temp_c: json['current']['temp_c'],
      maxtemp_c: json['forecast']['forecastday'][0]['day']['maxtemp_c'],
      mintemp_c: json['forecast']['forecastday'][0]['day']['mintemp_c'],
      condition_text: json['current']['condition']['text'],
      condition_icon: json['current']['condition']['icon'],
    );
  }
}
