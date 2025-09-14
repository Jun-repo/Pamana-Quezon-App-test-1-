import 'package:flutter/material.dart';
import 'package:pamana_quezon/home_page.dart';
import 'package:pamana_quezon/register_page.dart';
import 'package:pamana_quezon/slide_page_route.dart';

class PinCodePage extends StatefulWidget {
  const PinCodePage({super.key});

  @override
  State<PinCodePage> createState() => _PinCodePageState();
}

class _PinCodePageState extends State<PinCodePage> {
  String enteredCode = "";

  void onKeyTap(String value) {
    if (enteredCode.length < 6) {
      setState(() {
        enteredCode += value;
      });
    }
  }

  void onDelete() {
    if (enteredCode.isNotEmpty) {
      setState(() {
        enteredCode = enteredCode.substring(0, enteredCode.length - 1);
      });
    }
  }

  void onSubmit() {
    if (enteredCode.length == 6) {
      if (enteredCode == "123456") {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("✅ Access Granted")));
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("❌ Wrong Passcode")));
        setState(() {
          enteredCode = "";
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            const Text(
              "Enter Passcode",
              style: TextStyle(color: Colors.black, fontSize: 22),
            ),
            SizedBox(height: screenHeight * 0.04),

            // Circles for passcode (now 6)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(6, (index) {
                bool filled = index < enteredCode.length;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: filled ? Colors.black : Colors.transparent,
                    border: Border.all(color: Colors.black, width: 2),
                    shape: BoxShape.circle,
                  ),
                );
              }),
            ),
            SizedBox(height: screenHeight * 0.08),

            // Number Pad
            buildNumberPad(screenWidth, screenHeight),

            SizedBox(height: screenHeight * 0.06),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      SlidePageRoute(
                        page: const HomePage(),
                        transitionType: TransitionType.slideFromRight,
                      ),
                    );
                  },
                  child: const Text(
                    "Back",
                    style: TextStyle(color: Colors.black87),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      SlidePageRoute(
                        page: const RegisterPage(),
                        transitionType: TransitionType.slideFromRight,
                      ),
                    );
                  },
                  child: const Text(
                    "Register",
                    style: TextStyle(color: Colors.black87),
                  ),
                ),
              ],
            ),
            SizedBox(height: screenHeight * 0.02),
          ],
        ),
      ),
    );
  }

  Widget buildNumberPad(double screenWidth, double screenHeight) {
    final keys = [
      [
        {"digit": "1", "letters": ""},
        {"digit": "2", "letters": "ABC"},
        {"digit": "3", "letters": "DEF"},
      ],
      [
        {"digit": "4", "letters": "GHI"},
        {"digit": "5", "letters": "JKL"},
        {"digit": "6", "letters": "MNO"},
      ],
      [
        {"digit": "7", "letters": "PQRS"},
        {"digit": "8", "letters": "TUV"},
        {"digit": "9", "letters": "WXYZ"},
      ],
      [
        {"digit": "⌫", "letters": "DEL"}, // delete
        {"digit": "0", "letters": ""},
        {"digit": "✓", "letters": "OK"}, // submit
      ],
    ];

    return Column(
      children: keys.map((row) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: row.map((key) {
            String digit = key["digit"]!;
            String letters = key["letters"]!;
            if (digit == "⌫") {
              return buildKey(digit, letters, onDelete, screenWidth);
            } else if (digit == "✓") {
              return buildKey(digit, letters, onSubmit, screenWidth);
            } else {
              return buildKey(
                digit,
                letters,
                () => onKeyTap(digit),
                screenWidth,
              );
            }
          }).toList(),
        );
      }).toList(),
    );
  }

  Widget buildKey(
    String digit,
    String letters,
    VoidCallback onTap,
    double screenWidth,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(12),
        width: screenWidth * 0.2,
        height: screenWidth * 0.2,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color.fromARGB(197, 72, 41, 41),
          border: Border.all(color: Colors.black54, width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              digit,
              style: const TextStyle(color: Colors.white, fontSize: 26),
            ),
            if (letters.isNotEmpty)
              Text(
                letters,
                style: const TextStyle(color: Colors.white60, fontSize: 12),
              ),
          ],
        ),
      ),
    );
  }
}
