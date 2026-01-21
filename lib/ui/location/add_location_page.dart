import 'package:absensigeotag/bloc/location/location_cubit.dart';
import 'package:absensigeotag/models/location_models.dart';
import 'package:absensigeotag/utils/helper/location_permission_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';

class AddLocationPage extends StatelessWidget {
  final TextEditingController nameCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tambah Lokasi')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameCtrl,
              decoration: InputDecoration(labelText: 'Nama Lokasi'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                final hasPermission =
                    await LocationPermissionHelper.handlePermission();

                if (!hasPermission) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Izin lokasi ditolak. Aktifkan lokasi di pengaturan.',
                      ),
                    ),
                  );
                  return;
                }

                final position = await Geolocator.getCurrentPosition(
                  desiredAccuracy: LocationAccuracy.high,
                );

                context.read<LocationCubit>().addLocation(
                  LocationModel(
                    name: nameCtrl.text,
                    latitude: position.latitude,
                    longitude: position.longitude,
                  ),
                );

                Navigator.pop(context);
              },
              child: Text('Simpan Lokasi'),
            ),
          ],
        ),
      ),
    );
  }
}
