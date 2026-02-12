import 'package:flutter/material.dart';

LinearGradient lightScaffoldGradient = const LinearGradient(
  begin: Alignment.bottomCenter,
  end: Alignment.topCenter,
  colors: [
    Color(0xFFF7F2E6),
    Color(0xFFECEBE6),
    Color(0xFFE6E5E1),
  ],
  stops: [0.0, 0.45, 1.0],
);

LinearGradient fundyLogoGradient = const LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [
    Color(0xFFFFD766), // highlight gold
    Color(0xFFE6B93C), // core gold
    Color(0xFFB58A1F), // grounded base
  ],
);
