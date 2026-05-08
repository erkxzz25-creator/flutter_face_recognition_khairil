import 'package:flutter/material.dart';
import 'home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,

        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        body: Container(
          width: double.infinity,

          height: double.infinity,

          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,

              end: Alignment.bottomCenter,

              colors: [Color(0xFF020B1F), Color(0xFF071B3B), Color(0xFF020B1F)],
            ),
          ),

          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                // 🔥 LOGO
                Container(
                  width: 170,

                  height: 170,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                  ),

                  child: Image.asset("assets/logo.png"),
                ),

                const SizedBox(height: 25),

                // 🔥 TEXT
                const Text(
                  "KhrlNval",

                  style: TextStyle(
                    fontSize: 42,

                    fontWeight: FontWeight.bold,

                    color: Color(0xFF00D9FF),

                    letterSpacing: 2,
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  "Smart Detection & Recognition System",

                  style: TextStyle(
                    color: Colors.white70,

                    fontSize: 16,

                    letterSpacing: 1,
                  ),
                ),

                const SizedBox(height: 50),

                // 🔥 LOADING
                const CircularProgressIndicator(color: Color(0xFF00D9FF)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
