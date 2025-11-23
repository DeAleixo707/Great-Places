import 'dart:core';
import 'dart:io';
import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:greate_places/models/place.dart';
import 'package:greate_places/utils/db_Util.dart';
import 'package:greate_places/utils/location_Util.dart';

class GreatPlace with ChangeNotifier {
  List<Place> _items = [];

  List<Place> get items => [..._items];
  Future<void> loadPlaces() async {
    final dataList = await DbUtil.getData('places');
    
    _items =
        dataList
            .map(
              (item) => Place(
                id: item['id'],
                title: item['title'],
                image: File(item['image']),
                location: PlaceLocation(
                  latitude: item['latitude'],
                  longitude: item['longitude'],
                  address: item['adress'],
                ), // Assuming location is not used in this example
              ),
            )
            .toList();
    notifyListeners();
  }

  int get itemsCount {
    return _items.length;
  }

  Place findById(int index) {
    return _items[index];
  }

  Future<void> addPlace(String tittle, File image, LatLng position) async {
    String address = await LocationUtil.getAdressFrom(position);
    final newPlace = Place(
      id: Random().nextDouble().toString(),
      title: tittle,
      location: PlaceLocation(
        latitude: position.latitude,
        longitude: position.longitude,
        address: address,
      ),

      image: image,
    );
    await DbUtil.insert('places', {
      'id': newPlace.id,
      'title': newPlace.title,
      'image': newPlace.image.path,
      'adress': address,
      'latitude': position.latitude,
      'longitude': position.longitude,
    });
    _items.add(newPlace);
    notifyListeners();
  }
}
