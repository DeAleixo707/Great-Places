import 'package:flutter/material.dart';
import 'package:greate_places/providers/great_Places.dart';
import 'package:greate_places/utils/app_routes.dart';
import 'package:provider/provider.dart';

class PlacesListScreen extends StatelessWidget {
  const PlacesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Places List'),
        backgroundColor: Theme.of(context).primaryColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            style: ButtonStyle(
              foregroundColor: WidgetStateProperty.all<Color>(Colors.white),
            ),
            onPressed: () {
              Navigator.of(context).pushNamed('/place-form');
            },
          ),
        ],
      ),
      body: FutureBuilder(
        future: Provider.of<GreatPlace>(context, listen: false).loadPlaces(),
        builder:
            (ctx, snapshot) =>
                snapshot.connectionState == ConnectionState.waiting
                    ? const Center(child: CircularProgressIndicator())
                    : Consumer<GreatPlace>(
                      child: Center(
                        child: Text('Nenhum lugar cadastrado ainda!'),
                      ),
                      builder:
                          (context, greatPlace, ch) =>
                              greatPlace.itemsCount == 0
                                  ? ch!
                                  : ListView.builder(
                                    itemCount: greatPlace.itemsCount,
                                    itemBuilder:
                                        (ctx, i) => ListTile(
                                          leading: CircleAvatar(
                                            backgroundImage: FileImage(
                                              greatPlace.findById(i).image,
                                            ),
                                          ),
                                          title: Text(
                                            greatPlace.findById(i).title,
                                          ),
                                          onTap: () {
                                            Navigator.of(context).pushNamed(
                                              AppRoutes.PLACE_DETAIL,
                                              arguments: greatPlace.findById(i),
                                            );
                                          },
                                        ),
                                  ),
                    ),
      ),
    );
  }
}
