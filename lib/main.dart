import 'dart:math' as math;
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
      title: "Title Aplikasi",
      home: const MyHome(),
    );
  }
}

class MyHome extends StatelessWidget {
  const MyHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contoh Kotak"),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Kotak 1 - Gradient
            Container(
              width: 150,
              height: 100,
              margin: const EdgeInsets.only(top: 30, left: 20),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [Color.fromARGB(255, 33, 243, 138), Color.fromARGB(255, 48, 22, 53)],
                ),
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: const Center(
                child: Text(
                  "ini adalah teks di dalam container",
                  style: TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            // Kotak 2 - Miring
            Transform.rotate(
              angle: -math.pi / 18, // sekitar -10 derajat
              child: Container(
                width: 150,
                height: 100,
                alignment: Alignment.topCenter,
                margin: const EdgeInsets.only(top: 30, left: 20),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: const Center(
                  child: Text(
                    "ini adalah teks di dalam container",
                    style: TextStyle(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),

            // Kotak 3 - Dengan Foto
            Container(
              width: 150,
              height: 100,
              margin: const EdgeInsets.only(top: 30, left: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.0),
                image: const DecorationImage(
                  image: AssetImage('assets/images/Gemini_Generated_Image_bkd0q9bkd0q9bkd0.png'), // pastikan nama file benar
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                  color: Colors.black45, // lapisan transparan
                ),
  
              ),
            ),
          ],
        ),
      ),
    );
  }
}
