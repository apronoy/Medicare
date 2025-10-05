 import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_project/authentication/signupPage/signupScreen.dart';
import 'package:new_project/pages/home/home.dart';

 

import '../../../controler/login_controler/login_con.dart' show LoginCon;
import '../../../pages/common/custombutton.dart';
import '../forgotPassword/forgotPassWordPage.dart';

  
class loginpage extends StatelessWidget {
  const loginpage({super.key});

  @override
  Widget build(BuildContext context) {
    final logincontroler=Get.put(LoginCon());
    return Scaffold(
      body:Container(
        width: double.infinity,
        height: double.infinity,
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
              // text with gradiant ..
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
                "Welcome back",
                style: TextStyle(fontSize: 20, color: Colors.black54),
              ),
              const SizedBox(height: 40),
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
            Obx(()=>
              TextField(

                obscureText: !logincontroler.isShowPass.value,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(onPressed: (){
                    logincontroler.showpass();
                  }, icon: Icon(logincontroler.isShowPass.value ?Icons.visibility:Icons.visibility_off)),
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
            const SizedBox(height: 20),
      
            // Login button
            customButton(title: 'Log In',onpressed: () {
              Get.to(()=>const homePage());
            },),
            const SizedBox(height: 15),
      
            // Remember Me & Forgot Password
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(()=>
                    Row(
                    children: [
                      Switch(
                        value: logincontroler.remamberme.value,
                        onChanged: (v) {
                          logincontroler.remember(v);
                        },
                        activeColor: Colors.blue,
                      ),
                      const Text("Remember Me"),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Get.to(()=>ForgotPasswordPage());
                  },
                  child: const Text(
                    "Forgot Password?",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
      
            const Text("Or", style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 15),
      
            // Google login
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                icon:Image(image: AssetImage('assets/logo/Google.png')),
                label: const Text("Log in with Google",
                    style: TextStyle(color: Colors.black)),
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
                icon:  Image(image: AssetImage('assets/logo/apple.png')),
                label: const Text("Log in with Apple",
                    style: TextStyle(color: Colors.black)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {},
              ),
            ),
            const SizedBox(height: 30),
      
            // Sign Up
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("New To Medicare? "),
                GestureDetector(
                  onTap: () {
                    Get.to(()=>SignUpPage());
                  },
                  child: const Text(
                    "Sign Up",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            )
             
            ],
          ),
        ),
      ),
    ),
    );
    
  }
}