import 'package:flutter/material.dart';
import 'package:nguyenhoanghuy_2224802010446_lab6/accounts/register.dart';
import 'package:nguyenhoanghuy_2224802010446_lab6/services/auth_service.dart';

class LoginScreen extends StatelessWidget {

  LoginScreen({super.key});

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Login"),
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
                print("LOGIN BUTTON CLICKED");

                var response =
                    await AuthService().login(
                      emailController.text,
                      passwordController.text,
                    );

                      print(response.statusCode);
                      print(response.body);

                if(response.statusCode == 200){

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Login Success"),
                    ),
                  );
                }
                else{

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Login Failed"),
                    ),
                  );
                }
              },

              child: const Text("Login"),
            ),

            TextButton(
              onPressed: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RegisterScreen(),
                  ),
                );
              },

              child: const Text("Create Account"),
            )
          ],
        ),
      ),
    );
  }
}