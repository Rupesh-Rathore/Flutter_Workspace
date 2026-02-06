import 'package:flutter/material.dart';

void main() {
  runApp(const BirthdayCardApp(receiverName:"HOMOSAPIEN-AS-IN-RJ-AL-OMV20050101-G03",senderName:"HOMOSAPIEN-AS-IN-RJ-SGNR-RUP20030901-G03"));
}

class BirthdayCardApp extends StatelessWidget {
  final String receiverName;
  final String senderName;
  const BirthdayCardApp({
    super.key,
    required this.receiverName,
    required this.senderName,
  });


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Birthday Card",
          style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    // color: Colors.white,
                    color: Color.fromARGB(255, 219, 220, 223),
                    shadows: [
                      Shadow(
                        blurRadius: 4,
                        color: Colors.black,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),),
          backgroundColor: Color(0xFF7797CE),
        ),
        body: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/bdayIm.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: Stack(
            children: [
              // Top left text
              Positioned(
                top: 20,
                left: 20,
                child: Text(
                  "Happy Birthday $receiverName!",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    // color: Colors.white,
                    color: Color(0xFF464B6F),
                    shadows: [
                      Shadow(
                        blurRadius: 4,
                        color: Colors.black,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                ),
              ),
              // Bottom right text
              Positioned(
                bottom: 20,
                right: 20,
                child: Text(
                  "From $senderName",
                  style: TextStyle(
                    fontSize: 20,
                    fontStyle: FontStyle.italic,
                    // color: Colors.yellow,
                    color: Color(0xFF464B6F),
                    shadows: [
                      Shadow(
                        blurRadius: 4,
                        color: Colors.black,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
