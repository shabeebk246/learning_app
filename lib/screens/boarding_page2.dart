import 'package:flutter/material.dart';
import 'package:learning_app/screens/home_page.dart';
import 'package:learning_app/screens/main_navigation.dart';

import '../constants/clipper.dart';
import '../constants/dot.dart';
import '../constants/image_constants.dart';
import '../main.dart';

class BoardingPage2 extends StatefulWidget {
  const BoardingPage2({super.key});

  @override
  State<BoardingPage2> createState() => _BoardingPage2State();
}

class _BoardingPage2State extends State<BoardingPage2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                height: height*0.7,
                width: width*1,
                child: Image.asset(ImageConst.page2,fit: BoxFit.cover,),
              ),
              ClipPath(
                clipper: BottomCurveClipper(),
                child: Container(
                  height: height * 0.2,
                  width: width,
                  color: Colors.white,
                ),
              ),
              Positioned(
                  bottom: height*0.16,
                  child:
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: const Color(0xFF00ABBC),
                    child: Icon(
                      Icons.ac_unit, // replace with your logo
                      color: Colors.white,
                      size: 26,
                    ),
                  )
              )
            ],
          ),
          SizedBox(height: 24),
          Text(
            "Learn. Practice.Succeed.",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              "Structured content, mock tests, and progress tracking in one place.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              dot(isActive: true),
              dot(),
              dot(),
            ],
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00ABBC),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                },
                child: const Text(
                  "Next",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 12),
          TextButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => MainNavigation(),));
            },
            child: const Text(
              "Skip",
              style: TextStyle(
                color: Color(0xFF00ABBC),
              ),
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
