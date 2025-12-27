import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:location/location.dart';
import 'package:sparan/app/constants/fonts.dart';
import 'package:sparan/app/widgets/alertFormView.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../controllers/alertController.dart';
import '../controllers/home_controller.dart';

class AlertView extends GetView {
  getColors(bool value) {
    return value ? Colors.white : Colors.black;
  }


  AlertController controller = Get.put<AlertController>(AlertController());
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 15,
          ),
          Align(
            alignment: Alignment.topLeft,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              height: 50,
              child: Text(
                'Emergency Alert',
                style: defaultFont.copyWith(
                    fontSize: 22, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          Expanded(
              child: InkWell(
            onLongPress: () async {
              if (controller.isActivated.value) {
                controller.deactivateBuzzer();
              } else {
                showModalBottomSheet(
                    isScrollControlled: true,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20))),
                    context: context,
                    builder: (context) {
                      return FractionallySizedBox(
                          heightFactor: 0.92,
                          child: AlertForm(controller: controller));
                    });
                controller.activateBuzzer();
              }
            },
            splashColor: Colors.red,
            child: Container(
              child: Center(
                  child: CircleAvatar(
                backgroundColor: Colors.grey.shade200,
                radius: width * 0.32,
                child: Obx(() => Icon(
                      controller.isActivated.value
                          ? Icons.notifications_active_outlined
                          : Icons.notifications_outlined,
                      color: controller.isActivated.value
                          ? Colors.red
                          : Colors.black,
                      size: width * 0.32,
                    )),
              )),
            ),
          )),
          AutoSizeText(
            "Long Press the Buzzer to Sound the Buzzer",
            style:
                defaultFont.copyWith(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          SizedBox(
            height: 5,
          ),
          AutoSizeText("Note that the security system will be activated",
              style:
                  defaultFont.copyWith(fontSize: 14, color: Colors.blueGrey)),
          SizedBox(
            height: 50,
          )
        ],
      ),
    );
  }
}
