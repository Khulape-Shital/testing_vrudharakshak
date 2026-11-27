import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();
    // Trigger the animations after a slight delay
    Future.delayed(Duration(milliseconds: 500), () {
      setState(() {
        _opacity = 1.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Illustration Image with Fade Animation
          AnimatedOpacity(
            opacity: _opacity,
            duration: Duration(seconds: 1),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Image.asset(
                    "assets/images/elderly_illustration.jpg",
                    height: 250,
                  ),

            ),
          ),
          SizedBox(height: 20),
          // Welcome Text with Fade Animation
          AnimatedOpacity(
            opacity: _opacity,
            duration: Duration(seconds: 1),
            child: Column(
              children: [
                Text(
                  'Welcome to',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'VrudhaRakshak',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4A148C), // Purple color
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 40),
          // Buttons with Fade Animation
          AnimatedOpacity(
            opacity: _opacity,
            duration: Duration(seconds: 1),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Column(
                children: [
                  // Sign Up Button
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/signup'); // Navigate to Sign Up ScrRReen
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 230, 6, 6), // Purple color
                      padding: EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'Sign Up',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  // Login Button
                  OutlinedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/login'); // Navigate to Login Screen
                    },
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Color.fromARGB(255, 8, 1, 18), width: 2),
                      padding: EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'Login',
                        style: TextStyle(fontSize: 18, color: Color(0xFF4A148C)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
