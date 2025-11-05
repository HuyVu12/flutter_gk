import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:gk_02/models/user_model.dart';
import 'package:gk_02/services/firestore_service.dart';
import 'package:gk_02/services/n8n_service.dart';
import 'package:gk_02/services/navigator_service.dart';
import 'package:image_picker/image_picker.dart';

class EditUserVm extends ChangeNotifier {
  UserModel? user;
  bool isLoading = false;
  String errorMessage = '';
  List<UserModel> listUsers = [];
  EditUserVm({required this.user});
  FirestoreService _service = FirestoreService();

  XFile? image;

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
    required context,
    required username,
    required email,
    required password,
  }) async {
    isLoading = true;

    user!.username = username;
    user!.email = email;
    user!.password = password;
    notifyListeners();
    var linkImage = user!.imageUrl;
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
    await _service.updateUser(user: newUser);
    user = newUser;
    isLoading = false;
    errorMessage = "Chỉnh sửa thành công";
    notifyListeners();
  }
}
