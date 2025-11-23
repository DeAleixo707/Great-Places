import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:greate_places/providers/great_Places.dart';
import 'package:greate_places/widgets/image_input.dart';
import 'package:greate_places/widgets/location_input.dart';
import 'package:provider/provider.dart';

class PlacesFormScreen extends StatefulWidget {
  const PlacesFormScreen({super.key});

  @override
  State<PlacesFormScreen> createState() => _PlacesFormScreenState();
}
class _PlacesFormScreenState extends State<PlacesFormScreen> {
  final _titleController = TextEditingController();
  File? _pickedImage;
  LatLng? _pickedLocation;

  void _selectImage(File pickedImage) {
    setState(() {
       _pickedImage = pickedImage;
    });
  }

  void _selectLocation(LatLng selectedLocation) {
    setState(() {
       _pickedLocation = selectedLocation;
    }); 
  }

  bool isValidForm() {
    return _titleController.text.isNotEmpty &&
        _pickedImage != null &&
        _pickedLocation != null;
  }

void _submitForm() async {
  print("Submit clicado");
  print("Título: ${_titleController.text}");
  print("Imagem: ${_pickedImage?.path}");
  print("Localização: ${_pickedLocation?.latitude}, ${_pickedLocation?.longitude}");

  if (!isValidForm()) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Preencha todos os campos')),
    );
    return;
  }

  try {
    await Provider.of<GreatPlace>(
      context,
      listen: false,
    ).addPlace(_titleController.text, _pickedImage!, _pickedLocation!);
    Navigator.of(context).pop();
  } catch (error) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Erro ao salvar: $error')),
    );
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adicionar Lugar'),

        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                TextField(
                  controller: _titleController,
                  decoration: const InputDecoration(labelText: 'Nome do Lugar'),
                ),
                const SizedBox(height: 10),
                ImageInput(onSelectImage: _selectImage),
                const SizedBox(height: 10),
                LocationInput(selectedLocation: _selectLocation),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(left: 0, right: 0, bottom: 0),
            child: ElevatedButton.icon(
              onPressed: 
              isValidForm() ?
              _submitForm : null,
              label: const Text('Adicionar'),
              icon: const Icon(Icons.add),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                elevation: 0,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                backgroundColor: Colors.amber,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                  side: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
