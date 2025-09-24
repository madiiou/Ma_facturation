import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'package:winnastock/model/Model.dart';
import 'package:winnastock/utils/my_style.dart';

// ignore: must_be_immutable
class BuildImage extends StatelessWidget {
  final ImagePicker _imagePicker = ImagePicker();
  late Model model;
  late Function updateUI, update;
  late String pathimage;
  late String tagprocess_image;

  BuildImage({
    super.key,
    required this.tagprocess_image,
    required this.model,
    required this.updateUI,
    required this.update,
    required this.pathimage,
  });

  static Future<void> sendImageFromFile(Model model, String pathimage,
      String tagprocessImage, File imageFile) async {
    model.current_image = imageFile.path;
    model.current_imageBase64 = base64Encode(imageFile.readAsBytesSync());

    model.sendImageEdit(pathimage, tagprocessImage);
  }

  @override
  Widget build(BuildContext context) {
    return _buildOneImage(model.current_image, pathimage);
  }

  Widget _buildOneImage(String image, String pathimage) {
    int srcImag = 0;
    if (image == "DEFAULT_IMG") {
      srcImag = 0;
    } else if (image == model.current_image)
      srcImag = 1; //encours edition
    else {
      srcImag = 2;
    } //image sur internet
    return Container(
      padding: const EdgeInsets.all(16.0),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.center,
            child: Container(
              height: 300.0,
              width: 300.0,
              padding: const EdgeInsets.all(10.0),
              child: (srcImag == 0)
                  ? IconButton(
                      icon: const Icon(Icons.photo_camera_outlined,
                          color: Colors.black),
                      onPressed: () {},
                    )
                  : (srcImag == 2)
                      ? CircleAvatar(
                          radius: 40.0,
                          backgroundImage: NetworkImage(
                              "https://apistock.wiseandwinner.com/Images/$pathimage/$image"))
                      : Image.file(File(image), fit: BoxFit.fill),
            ),
          ),
          const SizedBox(height: 10.0),
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              icon: const Icon(Icons.photo, color: Colors.black),
              onPressed: () {
                getImage(ImageSource.gallery);
              },
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              _validateImage();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: MyStyle.cambridgeBlue,
            ),
            child: const Row(
              children: [
                Icon(Icons.photo_camera, color: Colors.white),
                SizedBox(width: 8),
                Text('Valider', style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future getImage(ImageSource imageSource) async {
    var nouvelleImage = await _imagePicker.pickImage(source: imageSource);
    if (nouvelleImage != null) {
      File file = File(nouvelleImage.path);
      model.current_image = file.path;
      model.current_imageBase64 = base64Encode(file.readAsBytesSync());
      updateUI();
    } else {}
  }

  _validateImage() {
    model.sendImageEdit(pathimage, tagprocess_image);
  }
}
