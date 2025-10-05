import 'package:flutter/material.dart';

class FileUp extends StatefulWidget {
  const FileUp({super.key});

  @override
  State<FileUp> createState() => _FileUpState();
}

class _FileUpState extends State<FileUp> {
  // Mock uploaded files
  final List<String> files = [
    "Medical report.pdf",
    "Medical report.doc",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFFBFF), // light background
     

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [
            Color(0xFFE3F2FD), Color(0xFFB2DFDB)
          ]
          ,
         begin: Alignment.topCenter,
         end: Alignment.bottomCenter
          )
        ),
        child: SafeArea(
           child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              //appbar ...
           Row(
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
                SizedBox(height: 50),
                // upload file card ..
                
                const Text(
                  "Upload Files",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87),
                ),
                const SizedBox(height: 16),
          
                // Upload Box
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F2FF),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.add_circle,
                          color: Color(0xFF1B53AE), size: 40),
                      const SizedBox(height: 10),
                      const Text(
                        "Upload files",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87),
                      ),
                      const SizedBox(height: 6),
                      const Text("Click to browse files",
                          style: TextStyle(color: Colors.black54, fontSize: 14)),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFAEDBFF),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          // TODO: Add file picker
                        },
                        child: const Text("Upload",
                            style: TextStyle(color: Colors.black)),
                      ),
                      const SizedBox(height: 8),
                      const Text("max file size 10MB",
                          style: TextStyle(color: Colors.black54, fontSize: 12)),

                          SizedBox(height: 15),
                          SizedBox(
                  width: 400,
                  height: 200,
                  child: ListView.builder(
                    itemCount: files.length,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE3F2FF),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFBBDFFF)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.insert_drive_file,
                                color: Colors.grey, size: 28),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                files[index],
                                style: const TextStyle(
                                    fontSize: 15, fontWeight: FontWeight.w500),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.visibility, color: Colors.grey),
                              onPressed: () {},
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.grey),
                              onPressed: () {
                                setState(() {
                                  files.removeAt(index);
                                });
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
          
                // Uploaded files list

                Container(
                  child: Column(
                    children: [

                      
                    ],
                  ),
                ),

                
              ],
            ),
          ),
        ),
      ),

      // ✅ Bottom Navigation
      // bottomNavigationBar: BottomNavigationBar(
      //   backgroundColor: const Color(0xFFCEE9FF),
      //   selectedItemColor: const Color(0xFF1B53AE),
      //   unselectedItemColor: Colors.black45,
      //   items: const [
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.add_circle_outline),
      //       label: "Upload",
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.chat_bubble_outline),
      //       label: "Ai Chat",
      //     ),
      //   ],
      // ),
    );
  }
}
