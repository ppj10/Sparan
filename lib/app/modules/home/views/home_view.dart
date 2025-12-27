import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:sparan/app/modules/home/views/alert_view_view.dart';
import 'package:sparan/app/modules/home/views/weather_view.dart';
import 'package:sparan/app/widgets/alertFormView.dart';
import 'package:sparan/app/widgets/sparanBottomNavigationBar.dart';

import '../../../constants/colors.dart';
import '../../../widgets/bottomModelSheetWidget.dart';
import '../controllers/alertController.dart';
import '../controllers/home_controller.dart';
import 'group_view.dart';
import 'map_view.dart';

class HomeView extends GetView<HomeController> {
  Widget getPage(
    int index,
  ) {
    switch (index) {
      case 0:
        return AlertView();
      case 1:
        return MapView();

      case 2:
        return GroupView();

      case 3:
        return WeatherView();

      default:
        return AlertView();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Username",
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
        actions: [
          // Padding(
          //   padding: const EdgeInsets.all(8.0),
          //   child: InkWell(
          //     onTap: () {},
          //     child: Icon(Icons.notifications_outlined),
          //   ),
          // )
        ],
        leading: Padding(
            padding: const EdgeInsets.only(left: 5),
            child: CircleAvatar(
              backgroundColor: Colors.blueGrey,
              child: Icon(
                Icons.person,
                size: 30,
                color: Colors.white,
              ),
            )),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        elevation: 0.1,
        onPressed: () {
          showModalBottomSheet(
              isScrollControlled: true,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20))),
              context: context,
              builder: (context) {
                return FractionallySizedBox(
                    heightFactor: 0.94, child: BottomModelSheetWidget());
              });
        },
        child: Icon(
          CupertinoIcons.circle_grid_3x3,
          color: btnColor,
        ),
      ),
      bottomNavigationBar: SparanBottomNavigationBar(controller: controller),
      body: Obx(() => getPage(controller.currentPageIndex.value)),
    );
  }
}
