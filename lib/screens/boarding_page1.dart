import 'package:flutter/material.dart';
import 'package:learning_app/constants/image_constants.dart';
import 'package:learning_app/screens/boarding_page2.dart';
import 'package:learning_app/screens/home_page.dart';
import 'package:learning_app/screens/main_navigation.dart';

import '../constants/clipper.dart';
import '../constants/dot.dart';
import '../main.dart';

class BoardingPage1 extends StatefulWidget {
  const BoardingPage1({super.key});

  @override
  State<BoardingPage1> createState() => _BoardingPage1State();
}

class _BoardingPage1State extends State<BoardingPage1> {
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
                child: Image.asset(ImageConst.page1,fit: BoxFit.cover,),
              ),
             ClipPath(
               clipper: BottomCurveClipper(),
               child: Container(
                 height: height * 0.18,
                 width: width,
                 color: Colors.white,
               ),
             ),
              Positioned(
                bottom: height*0.14,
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
          Text(
            "Smarter Learning \n Starts Here",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              "Personalized lessons that adapt to your pace and goals.",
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
                  Navigator.push(context, MaterialPageRoute(builder: (context) => BoardingPage2(),));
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







