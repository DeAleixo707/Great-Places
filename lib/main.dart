import 'package:flutter/material.dart';
import 'package:greate_places/providers/great_Places.dart';
import 'package:greate_places/screens/place_Detail_Screen.dart';
import 'package:greate_places/screens/places_Form_Screen.dart';
import 'package:greate_places/screens/places_List_Screen.dart';
import 'package:greate_places/utils/app_routes.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const GreatPlaces());
}

class GreatPlaces extends StatelessWidget {
  const GreatPlaces({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => GreatPlace(),
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          primaryColor: Colors.deepPurple,
        ),
        home: PlacesListScreen(),
        routes: {
          AppRoutes.PLACE_FORM: (ctx) => const PlacesFormScreen(),
          AppRoutes.PLACE_DETAIL: (ctx)=>const PlaceDetailScreen()
        },
      ),
    );
  }
}
