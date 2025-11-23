import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart' as sysPath;

class ImageInput extends StatefulWidget {
  final Function(File pickedImage)? onSelectImage;
  const ImageInput({super.key, this.onSelectImage});

  @override
  State<ImageInput> createState() => _ImageInputState();
}

class _ImageInputState extends State<ImageInput> {
  File? _storedImage;

  _takePicture() async {
    final ImagePicker _picker = ImagePicker();
    XFile? imageFile = await _picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
    );
    if (imageFile == null) {
      return;
    }
    setState(() {
      _storedImage = File(imageFile.path);
    });
    final appDir= await sysPath.getApplicationDocumentsDirectory();
    String fileName= path.basename(imageFile.path);
    final savedImage= await _storedImage!.copy(
      '${appDir.path}/$fileName',
    );
    if (widget.onSelectImage != null) {
      widget.onSelectImage!(savedImage);
      
    }
    
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: 170,
          height: 100,
          decoration: BoxDecoration(border: Border.all(width: 2)),

          child:
              _storedImage != null
                  ? Image.file(
                    _storedImage!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  )
                  : const Center(child: Text('No Image Taken')),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: SizedBox(
            height: 100,
            child: TextButton.icon(
              label: const Text('Capture Image'),
              icon: const Icon(Icons.camera),
              onPressed: _takePicture,
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                  side: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
