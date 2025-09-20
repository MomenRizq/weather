import 'package:dio/dio.dart';
import 'package:weather/models/weather_model.dart';

class WeatherService {
  final Dio dio;

  WeatherService({required this.dio});

  final String baseUrl = "http://api.weatherapi.com/v1";
  final String apiKey = "1c1b3479229341a296a203606251609";

  Future<WeatherModel> getCurrentWeather({required String cityName}) async {
    Response response =
        await dio.get('${baseUrl}/forecast.json?key=$apiKey&q=$cityName');

    WeatherModel weatherModel = WeatherModel.fromJson(response.data);

    return weatherModel;
  }
}
