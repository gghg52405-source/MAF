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
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFD1C4E9), 
        title: const Center(
          child: Text(
            "Flutter Image for ramorn",
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              
            
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  'https://picsum.photos/300/200', 
                  width: 300,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 20),

              
              const Text(
                "Row Layout ☆",
                style: TextStyle(fontSize: 18, color: Color.fromARGB(255, 6, 229, 62), fontWeight: FontWeight.bold),
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.star, color: Color.fromARGB(255, 255, 0, 0), size: 40),
                  Icon(Icons.star, color: Colors.orange, size: 40),
                  Icon(Icons.star, color: Color.fromARGB(255, 0, 255, 51), size: 40),
                  Icon(Icons.star, color: Color.fromARGB(255, 234, 0, 255), size: 40),
                  Icon(Icons.star, color: Color.fromARGB(255, 25, 0, 255), size: 40),
                ],
              ),

              const SizedBox(height: 20),

              
              const Text(
                "Column Layout ☆",
                style: TextStyle(fontSize: 18, color: Color.fromARGB(255, 0, 241, 109), fontWeight: FontWeight.bold),
              ),
              const Column(
                children: [
                  Icon(Icons.star, color: Color.fromARGB(255, 0, 255, 98), size: 30),
                  Icon(Icons.star, color: Color.fromARGB(255, 150, 7, 16), size: 30),
                  Icon(Icons.star, color: Color.fromARGB(255, 255, 0, 0), size: 30),
                  Icon(Icons.star, color: Colors.orange, size: 30),
                  Icon(Icons.star, color: Color.fromARGB(255, 21, 0, 255), size: 30),
                ],
              ),

              const SizedBox(height: 10),

              // ៤. ផ្នែក Counter
              const Text("Welcome to flutter for you"),
              Text(
                '$_counter',
                style: const TextStyle(fontSize: 30),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        backgroundColor: const Color(0xFFEDE7F6),
        child: const Icon(Icons.add),
      ),
    );
  }
}