import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:gk_02/models/user_model.dart';
import 'package:gk_02/services/firestore_service.dart';
import 'package:gk_02/services/n8n_service.dart';
import 'package:image_picker/image_picker.dart';

class AddUserVm extends ChangeNotifier {
  final _service = FirestoreService();
  XFile? image;
  String errorMessage = '';
  bool isLoading = false;

  File? selectedImage;
  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      selectedImage = File(image!.path);
      notifyListeners();
    }
  }

  Future<void> addUser({
    required username,
    required email,
    required password,
  }) async {
    isLoading = true;
    notifyListeners();
    var linkImage = "";
    if (selectedImage != null) {
      linkImage = await N8nService.uploadFile(selectedFile: selectedImage!);
      log(linkImage);
    }
    var newUser = UserModel(
      username: username,
      email: email,
      password: password,
      imageUrl: linkImage,
    );
    _service.updateUser(user: newUser);

    isLoading = false;
    errorMessage = "Tạo tài khoản thành công";
    notifyListeners();
  }
}
