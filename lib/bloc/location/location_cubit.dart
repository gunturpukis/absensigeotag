import 'package:absensigeotag/models/location_models.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LocationCubit extends Cubit<List<LocationModel>> {
  LocationCubit() : super([]);

  void addLocation(LocationModel location) {
    emit([...state, location]);
  }
}
