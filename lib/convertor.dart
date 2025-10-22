import 'package:flutter/material.dart';

Color hexToColor(String hex) {
  hex = hex.replaceAll('#', '').toUpperCase();

  if (hex.length == 3) {
    hex = hex.split('').map((c) => '$c$c').join(); // Expand #FFF → FFFFFF
  }

  if (hex.length == 6) {
    hex = 'FF$hex';
  }

  return Color(int.parse(hex, radix: 16));
}
