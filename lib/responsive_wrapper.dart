import 'package:flutter/material.dart';

class ResponsiveWrapper extends StatelessWidget {
  final Widget child;
  const ResponsiveWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width < 600) {
      // 📱 Mobile
      return Container(
        color: Colors.white,
        child: child,
      );
    } else if (width < 1200) {
      // 💻 Tablet
      return Center(
        child: SizedBox(
          width: 800, // Limit content width
          child: child,
        ),
      );
    } else {
      // 🖥 Desktop
      return Center(
        child: SizedBox(
          width: 1000, // Wide but not full screen
          child: child,
        ),
      );
    }
  }
}
