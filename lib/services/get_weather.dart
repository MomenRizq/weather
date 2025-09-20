// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:weather/models/weather_model.dart';
// import 'package:weather/services/weather_service.dart';
// import 'package:weather/views/widget/weather_info_view.dart';

// Future<void> getWeather(
//     {required String cityName, required BuildContext context}) async {
//   try {
//     WeatherModel weatherModel =
//         await WeatherService(dio: Dio()).getCurrentWeather(cityName: cityName);

//     Navigator.of(context).push(
//       MaterialPageRoute(
//         builder: (context) => WeatherInfoView(weatherModel: weatherModel),
//       ),
//     );
//   } on DioException catch (e) {
//     final String errrorMessage = e.response?.data['error']['message'] ??
//         "OPS , something went wrong try again later";

//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//       content: Text(errrorMessage),
//       backgroundColor: Colors.red,
//     ));
//   }
// }
