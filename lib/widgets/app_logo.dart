import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double height;
  final BoxFit fit;
  const AppLogo({super.key, this.height = 40, this.fit = BoxFit.contain});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/noteharbor logo.png',
      height: height,
      fit: fit,
      filterQuality: FilterQuality.high,
      semanticLabel: 'NoteHarbor logo',
    );
  }
}
