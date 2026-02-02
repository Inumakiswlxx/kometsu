import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  Future<void> _markSeen(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('seenWelcome', true);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("assets/welcomepage.png", fit: BoxFit.cover),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: CupertinoButton(
                padding: const EdgeInsets.symmetric(
                  horizontal: 110,
                  vertical: 15,
                ),
                borderRadius: BorderRadius.circular(20),
                color: const Color(0xFFB47878),
                onPressed: () => _markSeen(context),
                child: Text(
                  "Get Started",
                  style: GoogleFonts.kaiseiOpti(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
