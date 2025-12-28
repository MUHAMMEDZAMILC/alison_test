import 'package:flutter/material.dart';

class AppAssetImage extends StatelessWidget {
  AppAssetImage({
    super.key,
    required this.imagename,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.color,
  });
  String imagename;
  double? width, height;
  BoxFit fit = BoxFit.cover;
  Color? color;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/$imagename',
      width: width,
      height: height,
      fit: fit,
      color: color,
    );
  }
}
