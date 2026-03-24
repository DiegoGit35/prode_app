import 'package:flutter/material.dart';

Widget _scoreBox(int score) {
  return Container(
    width: 40,
    height: 40,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: const Color(0xFF74ACDF), // celeste Argentina
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      score.toString(),
      style: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 18,
      ),
    ),
  );
}
