import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constants/constants.dart';
import '../modules/home/controllers/home_controller.dart';

class SparanBottomNavigationBar extends StatelessWidget {
  HomeController controller;
  SparanBottomNavigationBar({
    Key? key,
    required this.controller,
  }) : super(key: key);

  getColor(int currentPageIndex, int index) {
    if (currentPageIndex == index) {
      return btnColor;
    } else {
      return Colors.grey.shade500;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
        shape: CircularNotchedRectangle(),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12),
          height: 56,
          child: Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  BottonBarButton(
                      icon: Icons.notifications_outlined,
                      onPressed: () {
                        controller.changePageIndex(0);
                      },
                      color: getColor(controller.currentPageIndex.value, 0),
                      label: "Alert"),

                  BottonBarButton(
                      icon: Icons.location_on_outlined,
                      onPressed: () {
                        controller.changePageIndex(1);
                      },
                      color: getColor(controller.currentPageIndex.value, 1),
                      label: "Map"),
                  SizedBox(width: 40), // The dummy child
                  BottonBarButton(
                      icon: Icons.group_outlined,
                      onPressed: () {
                        controller.changePageIndex(2);
                      },
                      color: getColor(controller.currentPageIndex.value, 2),
                      label: "Groups"),

                  BottonBarButton(
                      icon: Icons.cloud_outlined,
                      onPressed: () {
                        controller.changePageIndex(3);
                      },
                      color: getColor(controller.currentPageIndex.value, 3),
                      label: "Weather"),
                ],
              )),
        ));
  }
}

class BottonBarButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color color;
  final String label;
  BottonBarButton({
    required this.icon,
    required this.onPressed,
    required this.color,
    required this.label,
  });
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12),
      child: InkWell(
        splashColor: btnColor.withOpacity(0.2),
        onTap: onPressed,
        child: Ink(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: color,
              ),
              SizedBox(
                height: 5,
              ),
              Text(
                label,
                style: TextStyle(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
