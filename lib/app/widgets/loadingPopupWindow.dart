import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class LoadingPopupWindow extends StatelessWidget {
  String message;
  LoadingPopupWindow({required this.message});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 50,
          width: 50,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: Colors.black,
          ),
        ),
        SizedBox(
          height: 5,
        ),
        Text("$message")
      ],
    );
  }
}
