import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UserImagePicker extends StatefulWidget {
  final Function(File pickedImage) imagePickFunction;

  const UserImagePicker(this.imagePickFunction, {super.key});

  @override
  _UserImagePickerState createState() => _UserImagePickerState();
}

class _UserImagePickerState extends State<UserImagePicker> {
  File? _pickedImage;
  bool isLoading = false;

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    setState(() {
      isLoading = true;
    });

    try {
      final pickedImage = await picker.pickImage(
        source: source,
        maxWidth: 150,
        imageQuality: 50,
      );

      if (pickedImage == null) {
        setState(() => isLoading = false);
        return;
      }

      final pickedImageFile = File(pickedImage.path);
      setState(() {
        _pickedImage = pickedImageFile;
        isLoading = false;
      });

      widget.imagePickFunction(pickedImageFile);
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error picking image: $e'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Column(
      children: <Widget>[
        CircleAvatar(
          backgroundColor: Theme.of(context).primaryColor,
          radius: screenWidth * 0.15,
          backgroundImage: _pickedImage != null
              ? FileImage(_pickedImage!)
              : const AssetImage("assets/images/faceIcon.png") as ImageProvider,
          child: isLoading
              ? const CircularProgressIndicator(
            backgroundColor: Colors.white,
          )
              : null,
        ),
        const SizedBox(height: 10),
        FittedBox(
          child: Row(
            children: <Widget>[
              TextButton.icon(
                onPressed: () => _pickImage(ImageSource.gallery),
                icon: const Icon(Icons.photo_library),
                label: const Text("Select Image"),
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(context).primaryColor,
                ),
              ),
              TextButton.icon(
                onPressed: () => _pickImage(ImageSource.camera),
                icon: const Icon(Icons.add_a_photo),
                label: const Text("Take new image"),
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(context).primaryColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
