import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Cubit sederhana: state-nya adalah warna dasar (seed) tema aplikasi.
class ThemeCubit extends Cubit<Color> {
  ThemeCubit() : super(const Color(0xFF6C5CE7));

  void setSeed(Color warna) => emit(warna);
}
