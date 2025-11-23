import 'dart:convert';

import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;

const GOOGLEAPIKEY = 'AIzaSyCGtSX6P_REQ3PNXQcr2I0RavUxsKwVM9Y';

class LocationUtil {
  static String getLocationPreview(double latitude, double longitude) {
    return 'https://maps.googleapis.com/maps/api/staticmap?center=$latitude,$longitude&zoom=13&size=600x300&maptype=roadmap'
        '&markers=color:blue%7Clabel:S%7C$latitude,$longitude'
        '&key=$GOOGLEAPIKEY';
  }

  static Future <String> getAdressFrom(LatLng position) async{
    final url = 'https://maps.googleapis.com/maps/api/geocode/json?latlng=${position.latitude},${position.longitude}=${GOOGLEAPIKEY}';
    final response= await http.get(Uri.parse(url));
    return jsonDecode(response.body)['results'][0]['formatted_address'];  

  }
}
