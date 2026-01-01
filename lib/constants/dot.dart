import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget dot({bool isActive = false}) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 4),
    width: isActive ? 10 : 8,
    height: isActive ? 10 : 8,
    decoration: BoxDecoration(
      color: isActive ? const Color(0xFF00ABBC) : Colors.grey.shade300,
      shape: BoxShape.circle,
    ),
  );
}