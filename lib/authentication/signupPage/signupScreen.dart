import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_project/controler/login_controler/signup_controler.dart';
import '../../pages/common/custombutton.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controler = Get.put(SignupControler());

    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE3F2FD), Color(0xFFB2DFDB)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 60),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // App title
              

                            ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFF339BF0), Color(0xFF1B53AE)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(bounds),
          child: const Text(
            "Medicare",
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.white, // 👈 Important for ShaderMask
            ),
          ),
        ),
             
                const Text(
                  "Create An Account",
                  style: TextStyle(fontSize: 20, color: Colors.black54),
                ),
                const SizedBox(height: 40),

                // Username field
                TextField(
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.person_outline),
                    hintText: "User name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                       borderSide: BorderSide.none
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 15),

                // Email field
                TextField(
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.email_outlined),
                    hintText: "abc@email.com",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 15),

                // Password field
                Obx(
                  () => TextField(
                    obscureText: controler.ispassShow.value,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        onPressed: () => controler.passwordToggle(),
                        icon: Icon(
                          controler.ispassShow.value
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                      hintText: "Enter your password",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                         borderSide: BorderSide.none
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 15),

                // Confirm Password field
                Obx(
                  () => TextField(
                    obscureText: controler.isConfirmPassShow.value,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        onPressed: () => controler.confirmPasswordToggle(),
                        icon: Icon(
                          controler.isConfirmPassShow.value
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                      hintText: "Confirm password",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                         borderSide: BorderSide.none
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                // Sign Up Button
                customButton(title: 'Sign Up',onpressed: () {
                  
                },),

                const SizedBox(height: 20),

                // OR Divider
                const Text("Or", style: TextStyle(color: Colors.black54)),
                const SizedBox(height: 20),

                // Google login
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    icon: Image(
                      image: AssetImage('assets/logo/Google.png'),
                      height: 24,
                    ),
                    label: const Text(
                      "Sign in with Google",
                      style: TextStyle(color: Colors.black),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                          
                      ),
                    ),
                    onPressed: () {},
                  ),
                ),
                const SizedBox(height: 15),

                // Apple login
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    icon: Image(
                      image: AssetImage('assets/logo/apple.png'),
                      height: 24,
                    ),
                    label: const Text(
                      "Sign in with Apple",
                      style: TextStyle(color: Colors.black),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        
                      ),
                    ),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
