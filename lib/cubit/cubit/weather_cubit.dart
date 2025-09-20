import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:weather/models/weather_model.dart';
import 'package:weather/services/weather_service.dart';
import 'package:weather/views/widget/weather_info_view.dart';

part 'weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit() : super(WeatherInitial());

  late WeatherModel weatherModel;

  late bool visible;

  Future<void> getWeather(
      {required String cityName, required BuildContext context}) async {
    visible = false;
    emit(WeatherLoading());

    try {
      weatherModel = await WeatherService(dio: Dio())
          .getCurrentWeather(cityName: cityName);

      emit(WeatherSuccess());
      visible = true;

      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => WeatherInfoView(),
        ),
      );
    } on DioException catch (e) {
      emit(WeatherError());
      final String errrorMessage = e.response?.data['error']['message'] ??
          "OPS , something went wrong try again later";

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(errrorMessage),
        backgroundColor: Colors.red,
      ));
    }
  }
}
