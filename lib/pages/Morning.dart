import 'package:alarmclock/pages/relaxunwind.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class Morning extends StatelessWidget {
  const Morning({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.asset(
                  'assets/morning1.png', // Replace with your image asset
                  width: double.infinity,
                  height: 500,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 16,
                  right: 16,
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        fontFamily:
                            'Inter', // optional, adjust based on your setup
                      ),
                      children: [
                        TextSpan(
                          text: 'Effortless',
                          style: TextStyle(color: Colors.white),
                        ),
                        TextSpan(
                          text: ' & ',
                          style: TextStyle(color: Colors.white),
                        ),
                        TextSpan(
                          text: 'Automatic',
                          style: TextStyle(color: Color(0xFFB98EFF)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'No need to set alarms manually. Wakey calculates the sunset time for your location and alerts you on time.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // const Center(
            //   child: Row(
            //     mainAxisSize: MainAxisSize.min,
            //     children: [
            //       DotIndicator(isActive: true),
            //       SizedBox(width: 8),
            //       DotIndicator(isActive: false),
            //       SizedBox(width: 8),
            //       DotIndicator(isActive: false),
            //     ],
            //   ),
            // ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFB98EFF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => Relaxunwind()));
                  },
                  child: const Text(
                    'Next',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}