import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:gk_02/models/user_model.dart';
import 'package:gk_02/services/firestore_service.dart';
import 'package:gk_02/services/navigator_service.dart';

class HomeVm extends ChangeNotifier {
  UserModel? user;
  bool isLoading = false;
  List<UserModel> listUsers = [];
  HomeVm({required this.user});
  FirestoreService _service = FirestoreService();

  Future<void> loadUsers() async {
    isLoading = true;
    notifyListeners();

    try {
      listUsers = await _service.getAllUsers();
      log('$listUsers');
    } catch (e) {
      debugPrint("Error loading users: $e");
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> deleteUser(String email) async {
    await _service.deleteUser(email: email);
    await loadUsers(); // reload list
  }

  void onClickEditUser(context, user) async {
    await NavigatorService.moveEditUserPage(context, user);
    await loadUsers();
    notifyListeners();
  }

  void onClickAddUser(context) async {
    await NavigatorService.moveAddUserPage(context);
    await loadUsers();
  }
}
