import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "DUC APP TUTORIAL", 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.white,
          foregroundColor: Colors.grey,
          elevation: 0,
        ),
        body: Column(
          children: [
            
            Expanded(
              flex: 3,
              child: Container(
                color: Colors.redAccent,
                width: double.infinity,
                
                child: Center(
                  child: Image.network(
                    'https://www.shutterstock.com/image-photo/sun-sets-behind-mountain-ranges-600nw-2479236003.jpg', // អាសយដ្ឋានរូបភាព
                    width: 400,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            
            Expanded(
              flex: 1,
              child: Row(
                children: [
                  Expanded(child: Container(color: Colors.deepPurple)),
                  Expanded(child: Container(color: Colors.teal)),
                ],
              ),
            ),

            Expanded(
              flex: 1,
              child: Container(color: Colors.yellowAccent),
            ),

            Expanded(
              flex: 1,
              child: Row(
                children: [
                  Expanded(flex: 2, child: Container(color: Colors.cyan)),
                  Expanded(flex: 1, child: Container(color: Colors.purpleAccent)),
                ],
              ),
            ),

            Expanded(
              flex: 1,
              child: Container(color: Colors.green),
            ),
          ],
        ),
      ),
    );
  }
}