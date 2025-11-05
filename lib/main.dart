import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:gk_02/firebase_options.dart';
import 'package:gk_02/view_models/login_vm.dart';
import 'package:provider/provider.dart';
import 'package:gk_02/views/login_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChangeNotifierProvider(
        create: (context) => LoginVm(),
        child: LoginView(),
      ),
    );
  }
}
