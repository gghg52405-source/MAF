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
        // ប្រើ Column ដើម្បីតម្រៀបប្រអប់ពីលើចុះក្រោម
        body: Column(
          children: [
            // ជួរទី ១: ពណ៌ក្រហម (flex: 3 គឺមានទំហំធំជាងគេ ៣ ដង)
            Expanded(
              flex: 3,
              child: Container(color: Colors.redAccent),
            ),
            
            // ជួរទី ២: បែងចែកជា ២ ប្រអប់ស្មើគ្នា (ស្វាយ និង បៃតងចាស់)
            Expanded(
              flex: 1,
              child: Row(
                children: [
                  Expanded(child: Container(color: Colors.deepPurple)),
                  Expanded(child: Container(color: Colors.teal)),
                ],
              ),
            ),

            // ជួរទី ៣: ពណ៌លឿង
            Expanded(
              flex: 1,
              child: Container(color: Colors.yellowAccent),
            ),

            // ជួរទី ៤: បែងចែកជា ២ (ខៀវខ្ចី ធំជាង ផ្កាឈូក ២ ដង)
            Expanded(
              flex: 1,
              child: Row(
                children: [
                  Expanded(flex: 2, child: Container(color: Colors.cyan)),
                  Expanded(flex: 1, child: Container(color: Colors.purpleAccent)),
                ],
              ),
            ),

            // ជួរទី ៥: ពណ៌បៃតង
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