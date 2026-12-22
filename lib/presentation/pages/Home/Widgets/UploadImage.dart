import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UploadImage extends StatefulWidget {
  const UploadImage({super.key});

  @override
  State<UploadImage> createState() => _UploadImageState();
}

class _UploadImageState extends State<UploadImage> {
  File? selectedImage;
  bool isUploading = false;

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();

    final XFile? pickedImage = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedImage != null) {
      setState(() {
        selectedImage = File(pickedImage.path);
      });
    }
  }

  Future<String?> uploadImage(File file) async {
    try {
      setState(() {
        isUploading = true;
      });

      final fileName = '${DateTime.now().millisecondsSinceEpoch}.png';

      final ref = FirebaseStorage.instance.ref().child(
        'Categories/Images/$fileName',
      );

      await ref.putFile(file);

      final url = await ref.getDownloadURL();

      return url;
    } catch (e) {
      return null;
    } finally {
      setState(() {
        isUploading = false;
      });
    }
  }

  Future<void> submit() async {
    if (selectedImage == null) return;

    final imageUrl = await uploadImage(selectedImage!);

    if (imageUrl != null) {
      Navigator.pop(context, imageUrl); // 👈 return URL (NOT file)
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload Image')),
      body: Column(
        children: [
          ElevatedButton(onPressed: pickImage, child: const Text('Pick Image')),

          const SizedBox(height: 20),

          if (selectedImage != null) Image.file(selectedImage!, height: 100),

          const SizedBox(height: 20),

          isUploading
              ? const CircularProgressIndicator()
              : ElevatedButton(onPressed: submit, child: const Text('Save')),
        ],
      ),
    );
  }
}
