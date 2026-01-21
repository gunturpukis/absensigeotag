import 'package:absensigeotag/bloc/location/location_cubit.dart';
import 'package:absensigeotag/ui/attendance/attendance_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LocationCubit(),
      child: MaterialApp(home: AttendancePage()),
    );
  }
}
