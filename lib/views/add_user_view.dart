import 'package:flutter/material.dart';
import 'package:gk_02/view_models/add_user_vm.dart';
import 'package:provider/provider.dart';

class AddUserView extends StatelessWidget {
  AddUserView({super.key});

  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AddUserVm>();

    if (vm.errorMessage.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(vm.errorMessage)));
        vm.errorMessage = '';
      });
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Add User"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          spacing: 20,
          children: [
            GestureDetector(
              onTap: () {
                vm.pickImage();
              },
              child: Stack(
                alignment: AlignmentGeometry.bottomRight,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle, // Giúp border tròn đều
                      border: Border.all(
                        color: Colors.blueGrey, // màu viền
                        width: 5, // độ dày viền
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: SizedBox(
                        width: 150,
                        height: 150,
                        child: vm.selectedImage == null
                            ? Image.asset(
                                'assets/images/default_user.png',
                                height: 100,
                                fit: BoxFit.cover,
                              )
                            : Image.file(vm.selectedImage!, fit: BoxFit.cover),
                      ),
                    ),
                  ),
                  Icon(Icons.image_search, size: 25),
                ],
              ),
            ),

            TextField(
              controller: usernameController,
              decoration: const InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            Divider(),
            ElevatedButton(
              onPressed: vm.isLoading
                  ? null
                  : () {
                      vm.addUser(
                        email: emailController.text,
                        password: passwordController.text,
                        username: usernameController.text,
                      );
                    },
              child: const Text("Add User"),
            ),
          ],
        ),
      ),
    );
  }
}
