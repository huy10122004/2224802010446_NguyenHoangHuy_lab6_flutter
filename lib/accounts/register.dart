import 'package:flutter/material.dart';
import 'package:nguyenhoanghuy_2224802010446_lab6/services/auth_service.dart';

class RegisterScreen extends StatelessWidget {

  RegisterScreen({super.key});

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Register"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                hintText: "Email",
              ),
            ),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                hintText: "Password",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                print("REGISTER BUTTON CLICKED");

                var response =
                    await AuthService().register(
                      emailController.text,
                      passwordController.text,
                    );

                      print(response.statusCode);
                      print(response.body);

                if(response.statusCode == 200){

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Register Success"),
                    ),
                  );

                  Navigator.pop(context);
                }
                else{
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Register Failed"),
                    ),
                  );
                }
              },

              child: const Text("Register"),
            )
          ],
        ),
      ),
    );
  }
}