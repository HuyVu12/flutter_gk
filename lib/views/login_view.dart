import 'package:flutter/material.dart';
import 'package:gk_02/view_models/login_vm.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});

  final emailController = TextEditingController(text: 'huyvuh1h@gmail.com');
  final passwordController = TextEditingController(text: '123');
  @override
  Widget build(BuildContext context) {
    // final vm = Provider.of<LoginVm>(context);

    final vm = context.watch<LoginVm>();

    if (vm.errorMessage.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(vm.errorMessage)));
        vm.errorMessage = '';
      });
    }

    return Scaffold(
      appBar: AppBar(title: Text("Login"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            spacing: 15,
            children: [
              LottieBuilder.asset('assets/lotties/login.json', height: 200),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("Email"),
                ),
              ),
              TextField(
                controller: passwordController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("Password"),
                ),
              ),
              FilledButton(
                onPressed: vm.isLoading
                    ? null
                    : () {
                        vm.onLogin(
                          context: context,
                          email: emailController.text,
                          password: passwordController.text,
                        );
                      },
                child: Text("Đăng nhập"),
              ),
              Divider(),
              TextButton(onPressed: () {}, child: Text("Quên mật khẩu?")),
            ],
          ),
        ),
      ),
    );
  }
}
