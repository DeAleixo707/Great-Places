import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:greate_places/screens/map_screen.dart';
import 'package:greate_places/utils/location_Util.dart';
import 'package:location/location.dart';

class LocationInput extends StatefulWidget {
  final Function selectedLocation;

  const LocationInput({super.key, required this.selectedLocation});

  @override
  State<LocationInput> createState() => _LocationInputState();
}

class _LocationInputState extends State<LocationInput> {
  String? previewImageUrl;

  void _showPreview(double lat, double lng) {
    final locationPreviw = LocationUtil.getLocationPreview(lat, lng!);

    setState(() {
      previewImageUrl = locationPreviw;
    });
  }

  Future<void> _getCurrentUserLocation() async {
    final locData = await Location().getLocation();
    _showPreview(locData.latitude!, locData.longitude!);
    widget.selectedLocation(LatLng(locData.latitude!, locData.longitude!));
  }

  Future<void> _selectOnMap() async {
    final LatLng selectedLocation = await Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (context) => const MapScreen(),
      ),
    );
    _showPreview(selectedLocation.latitude, selectedLocation.longitude);
    widget.selectedLocation(selectedLocation);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          alignment: Alignment.center,
          height: 170,
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 1),
          ),
          child:
              previewImageUrl == null
                  ? Text(
                    'Nenhum local selecionado',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  )
                  : Image.network(
                    previewImageUrl!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 170,
                  ),
        ),
        Row(
          children: [
            TextButton.icon(
              label: const Text('Localizar no mapa'),
              icon: const Icon(Icons.location_on),
              onPressed: _getCurrentUserLocation,
            ),
            TextButton.icon(
              label: const Text('Selecionar local'),
              icon: const Icon(Icons.map),
              onPressed: _selectOnMap,
            ),
          ],
        ),
      ],
    );
  }
}
