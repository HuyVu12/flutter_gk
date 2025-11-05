import 'package:flutter/material.dart';
import 'package:gk_02/models/user_model.dart';
import 'package:gk_02/view_models/add_user_vm.dart';
import 'package:gk_02/view_models/edit_user_vm.dart';
import 'package:gk_02/view_models/home_vm.dart';
import 'package:gk_02/views/add_user_view.dart';
import 'package:gk_02/views/edit_user_view.dart';
import 'package:gk_02/views/home_view.dart';
import 'package:provider/provider.dart';

class NavigatorService {
  static moveHomePage(context, UserModel userModel) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChangeNotifierProvider(
          create: (context) => HomeVm(user: userModel),
          child: HomeView(),
        ),
      ),
    );
  }

  static moveAddUserPage(context) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChangeNotifierProvider(
          create: (context) => AddUserVm(),
          child: AddUserView(),
        ),
      ),
    );
  }

  static moveEditUserPage(context, user) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChangeNotifierProvider(
          create: (context) => EditUserVm(user: user),
          child: EditUserView(),
        ),
      ),
    );
  }
}
