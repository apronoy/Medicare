 import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/instance_manager.dart';
import 'package:new_project/pages/home/chatbot/chatbot.dart';
import 'package:new_project/pages/home/fileupload/fileUp.dart';
 class homePage extends StatelessWidget {
  const homePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Gradient background
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE3F2FD), Color(0xFFB2DFDB)], 
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // App Bar.......
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Logo + Greeting
                    Row(
                      children: [
                        // logo 
                        Image(image: AssetImage('assets/logo/applogo.png')),
                        const SizedBox(width:105),
                        // name and gretttings
                        Column(
                           crossAxisAlignment: CrossAxisAlignment.center,
                          children: const [
                            Text(
                              "Good Morning",
                              style: TextStyle(fontSize: 10, color: Colors.black54),
                            ),
                            Text(
                              "Pronoy Sarkar",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    // Icons
                    Row(
                      children:   [
                    IconButton(onPressed: () {},icon:Icon(Icons.notifications_none) ,
                        ),
                          IconButton(onPressed: () {},icon:Icon(Icons.menu) ,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Upload section .....
              // Title 
               const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "Upload Files",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Upload Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color:Color.fromARGB(153, 223, 241, 255),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white),
                  ),
                  child: Column(
                    children: [
                     GestureDetector(
                      onTap: () {
                        
                      },
                       child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(borderRadius:BorderRadius.circular(100), color: Color.fromARGB(255, 174, 219, 255)),
                        child: Image(image: AssetImage('assets/logo/download.png'))),
                     ),
                      const SizedBox(height: 8),
                      const Text(
                        "Upload files",
                        style: TextStyle(fontWeight: FontWeight.bold,fontSize: 19),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        "Click to browse files",
                        style: TextStyle(color: Colors.black54,fontSize: 19),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: 209,
                        height: 40,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor:  Color.fromARGB(255, 174, 219, 255),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text("Upload",style: TextStyle(fontSize: 16,color: Colors.black,fontWeight: FontWeight.w500),),
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        "max file size 10MB",
                        style: TextStyle(fontSize: 12, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Empty state text
              const Expanded(
                child: Center(
                  child: Text(
                    "No files uploaded yet",
                    style: TextStyle(color: Colors.black54),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 201, 233, 238),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children:   [
                GestureDetector(
                  onTap: () => Get.to(()=>FileUp()),
                  child: CircleAvatar(
                    backgroundColor: Color.fromARGB(255, 27, 83, 174),
                    radius: 20,
                    child: Icon(Icons.add, color: Colors.white),
                  ),
                ),
                SizedBox(height: 4),
                Text("Upload", style: TextStyle(fontSize: 12)),
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children:   [
                GestureDetector(
                  onTap: () {
                    Get.to(()=>Chatbot());
                  },
                  child: CircleAvatar(
                    backgroundColor: Color.fromARGB(255, 227, 242, 253),
                    radius: 20,
                    child: Image(image: AssetImage('assets/logo/chatbot.png')),
                  ),
                ),
                SizedBox(height: 4),
                Text("AI Chat", style: TextStyle(fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
