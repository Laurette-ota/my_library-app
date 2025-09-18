import 'package:flutter/material.dart';

BoxDecoration glassmorphicDecoration() {
  return BoxDecoration(
    color: Colors.white.withOpacity(0.1),
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: Colors.white.withOpacity(0.2), width: 1.5),
  );
}
