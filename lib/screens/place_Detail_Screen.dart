import 'package:flutter/material.dart';
import 'package:greate_places/models/place.dart';

class PlaceDetailScreen extends StatelessWidget {
  const PlaceDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
   Place place = ModalRoute.of(context)!.settings.arguments as Place; 
    return Scaffold(
      appBar: AppBar(
        title:Text(place.title),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: Center(
        child: Text(
          'Place details will be displayed here.',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
