import 'package:flutter/material.dart';
import 'package:gk_02/view_models/add_user_vm.dart';
import 'package:gk_02/view_models/edit_user_vm.dart';
import 'package:provider/provider.dart';

class EditUserView extends StatelessWidget {
  EditUserView({super.key});

  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<EditUserVm>();
    usernameController.text = vm.user!.username;
    passwordController.text = vm.user!.password;
    emailController.text = vm.user!.email;

    if (vm.errorMessage.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(vm.errorMessage)));
        vm.errorMessage = '';
      });
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Edit User"), centerTitle: true),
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
                        child: (vm.selectedImage != null)
                            ? Image.file(vm.selectedImage!, fit: BoxFit.cover)
                            : vm.user!.imageUrl.isNotEmpty
                            ? Image.network(
                                vm.user!.imageUrl,
                                fit: BoxFit.cover,
                              )
                            : Image.asset(
                                'assets/images/default_user.png',
                                height: 100,
                                fit: BoxFit.cover,
                              ),
                      ),
                    ),
                  ),
                  Icon(Icons.image_search, size: 25),
                ],
              ),
            ),

            TextField(
              enabled: false,
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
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
                        context: context,
                        email: emailController.text,
                        password: passwordController.text,
                        username: usernameController.text,
                      );
                    },
              child: const Text("Save User"),
            ),
          ],
        ),
      ),
    );
  }
}
