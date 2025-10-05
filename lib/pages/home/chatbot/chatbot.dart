import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';

class Chatbot extends StatefulWidget {
  const Chatbot({super.key});

  @override
  State<Chatbot> createState() => _ChatbotState();
}

class _ChatbotState extends State<Chatbot> {
  // user text feild .. 
  final TextEditingController _controller = TextEditingController();
  //  list to save message .. 
  final List<Map<String, dynamic>> messages = [];

  // Replace with your own Gemini API key ..
  final String apiKey = "AIzaSyBAXw-BazWFACMGscMg6bt97AOVEUpC02Y"; 
  final String model = "gemini-2.5-flash";
  final String baseUrl =
      "https://generativelanguage.googleapis.com/v1beta/models";

  // api integration .. 
  Future<String> _apiResponse(String prompt) async {
    final url = Uri.parse("$baseUrl/$model:generateContent?key=$apiKey");

    final body = jsonEncode({
      "contents": [
        {
          "parts": [
            {"text": prompt},
          ],
        },
      ],
    });

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: body,
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["candidates"][0]["content"]["parts"][0]["text"] ??
          "No response";
    } else {
      throw Exception("Gemini Error: ${response.body}");
    }
  }
// send message 
  void _sendMessage() async {
    String text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add({
        "message": text,
        "isUser": true,
        "time": _formatTime(DateTime.now()),
      });
    });
    _controller.clear();

    setState(() {
      messages.add({
        "message": "Analyzing...",
        "isUser": false,
        "time": _formatTime(DateTime.now()),
      });
    });

    int analyzingIndex = messages.length - 1;

    try {
      String reply = await _apiResponse(text);
      setState(() {
        messages[analyzingIndex] = {
          "message": reply,
          "isUser": false,
          "time": _formatTime(DateTime.now()),
        };
      });
    } catch (e) {
      setState(() {
        messages[analyzingIndex] = {
          "message": "Error: $e",
          "isUser": false,
          "time": _formatTime(DateTime.now()),
        };
      });
    }
  }
// formating date and time  

  String _formatTime(DateTime dt) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${twoDigits(dt.hour)}:${twoDigits(dt.minute)}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFFE3F2FD), Color(0xFFB2DFDB)],begin: Alignment.topCenter,end: Alignment.bottomCenter)
        ),
        child: Column(
          children: [
            //  Header.......
            Container(
              height: 115,
              width: double.infinity,
              decoration: const BoxDecoration(
                color:  Color(0xFFAEDBFF),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                ),
              ),
              child: SafeArea(
                child: Row(
                  children: [
                    SizedBox(width: 30),
                    // circular avater ...
                    Container(
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(100),border: Border.all(color: Colors.white)),
                      child: CircleAvatar(
                        
                        backgroundColor: Colors.white.withOpacity(0.5),
                        child: IconButton(onPressed: (){
                          Get.back();
                        }, icon: Icon(Icons.arrow_back ,color: const Color(0xFF1B53AE),)),
                      ),
                    ),
                    SizedBox(width: 50),
                   // chat logo ..
                    CircleAvatar( backgroundColor: const Color(0xFF1B53AE) ,child: Image(image: AssetImage('assets/logo/whitechatbot.png'))),
                    // name ...

                    SizedBox(width: 10),
                    Text(
                      "Medicare Bot",
                      style: TextStyle(
                        color: const Color(0xFF003049),
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                   ],
                ),
              ),
            ),
        
            //  Messages
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(10),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final msg = messages[index];
                  bool isUser = msg["isUser"];
        
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisAlignment: isUser
                          ? MainAxisAlignment.end
                          : MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!isUser) ...[
                          CircleAvatar(
                            backgroundColor:const Color(0xFF1B53AE) ,
                            radius: 16,
                            backgroundImage: AssetImage("assets/logo/whitechatbot.png"),
                          ),
                          SizedBox(width: 6),
                        ],
                        Flexible(
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: isUser
                                  ? Colors.white
                                  : const Color(0xFFCEE9FF),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12),
                                topRight: Radius.circular(12),
                                bottomLeft: isUser
                                    ? Radius.circular(12)
                                    : Radius.zero,
                                bottomRight: isUser
                                    ? Radius.zero
                                    : Radius.circular(12),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  msg["message"],
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  msg["time"] ?? "",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
        
            // ✅ Input Bar
            Container(
              height: 79,
              decoration: const BoxDecoration(
                color: Color(0xFFCEE9FF),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  children: [
                    Icon(Icons.mic_none, size: 30, color: Color(0xFF797979)),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: TextField(
                          controller: _controller,
                          decoration: InputDecoration(
                            hintText: "Type your message...",
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(100),
                            ),
                            filled: true,
                            fillColor: const Color(0xFF9ED4FF),
                          ),
                          onSubmitted: (_) => _sendMessage(),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.send_rounded,
                        size: 30,
                        color: const Color(0xFF1B53AE),
                      ),
                      onPressed: _sendMessage,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
 