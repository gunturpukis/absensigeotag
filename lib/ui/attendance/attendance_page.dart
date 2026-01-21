import 'package:absensigeotag/bloc/location/location_cubit.dart';
import 'package:absensigeotag/models/location_models.dart';
import 'package:absensigeotag/ui/location/add_location_page.dart';
import 'package:absensigeotag/utils/helper/distance_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';

class AttendancePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Absensi')),
      body: BlocBuilder<LocationCubit, List<LocationModel>>(
        builder: (context, locations) {
          if (locations.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Lokasi absensi belum tersedia',
                    style: TextStyle(color: Colors.red),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton.icon(
                    icon: Icon(Icons.add_location_alt),
                    label: Text('Tambah Lokasi'),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => AddLocationPage()),
                      );
                    },
                  ),
                ],
              ),
            );
          }

          final target = locations.first;

          return Center(
            child: ElevatedButton(
              onPressed: () async {
                final position = await Geolocator.getCurrentPosition();

                final distance = DistanceHelper.calculateDistance(
                  position.latitude,
                  position.longitude,
                  target.latitude,
                  target.longitude,
                );

                final isValid = distance <= 50;

                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text(
                      isValid ? 'Absensi Diterima' : 'Absensi Ditolak',
                    ),
                    content: Text(
                      'Jarak: ${distance.toStringAsFixed(2)} meter',
                    ),
                  ),
                );
              },
              child: Text('Check In'),
            ),
          );
        },
      ),
    );
  }
}
