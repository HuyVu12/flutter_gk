import 'package:flutter/material.dart';
import 'package:gk_02/services/firestore_service.dart';
import 'package:gk_02/services/navigator_service.dart';

class LoginVm extends ChangeNotifier {
  bool isLoading = false;
  String errorMessage = '';
  final _service = FirestoreService();

  Future<void> onLogin({
    required context,
    required String email,
    required String password,
  }) async {
    isLoading = true;
    notifyListeners();

    await _service.getAllUsers();

    var user = await _service.getUserByEmailPassword(
      email: email,
      password: password,
    );
    if (user == null) {
      errorMessage = "Thông tin không tồn tại.";
    } else {
      NavigatorService.moveHomePage(context, user);
    }
    isLoading = false;
    notifyListeners();
  }
}
