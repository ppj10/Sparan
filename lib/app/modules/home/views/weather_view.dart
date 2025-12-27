import 'package:flutter/material.dart';

import 'package:get/get.dart';

class WeatherView extends GetView {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: Text(
          'WeatherView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
