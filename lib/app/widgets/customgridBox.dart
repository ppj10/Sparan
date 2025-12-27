import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class IconPosition {
  double left;
  double bottom;

  IconPosition({required this.left, required this.bottom});
}

class CustomGridBox extends StatelessWidget {
  final double width;
  final double height;
  final IconData icon;
  final String title;
  final Color color;
  final double? iconSize;
  IconPosition? iconPosition;
  CustomGridBox(
      {Key? key,
      this.width = 180,
      this.height = 180,
      required this.title,
      required this.icon,
      required this.color,
      this.iconSize = 180,
      this.iconPosition})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                offset: Offset(2, 4),
                blurRadius: 20,
                color: Colors.grey.shade200)
          ]),
      child: Stack(
        children: [
          Positioned(
            top: 10,
            left: 10,
            child: AutoSizeText(
              title,
              style: TextStyle(
                  color: color, fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          Positioned(
            bottom: iconPosition!.bottom,
            right: iconPosition!.left,
            child: Icon(
              icon,
              color: color.withOpacity(0.6),
              size: iconSize,
            ),
          )
        ],
      ),
    );
  }
}
