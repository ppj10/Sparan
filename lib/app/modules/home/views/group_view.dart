import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:sparan/app/constants/fonts.dart';
import 'package:sparan/app/modules/home/controllers/groupController.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../controllers/home_controller.dart';
import '../pages/chatpage.dart';

class GroupView extends GetView<GroupController> {
  GroupView({Key? key}) : super(key: key);
  GroupController controller = Get.put(GroupController());
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: controller.channel,
        builder: (context, AsyncSnapshot<Channel> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: SizedBox(
                height: 50,
                width: 50,
                child: CircularProgressIndicator(
                  color: Colors.black,
                  strokeWidth: 2,
                ),
              ),
            );
          } else {
            return Container(
              child: Column(
                children: [
                  Card(
                    child: ListTile(
                        title: Text(
                          "रक्षक",
                          style: defaultFont.copyWith(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        trailing: InkWell(
                            onTap: () {
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => ChatPage(
                                        client: Get.find<HomeController>()
                                            .client
                                            .value,
                                        channel: snapshot.data!,
                                      )));
                            },
                            child:
                                Icon(CupertinoIcons.arrow_right_circle_fill))),
                  ),
                  Card(
                    child: ListTile(
                      trailing: Icon(CupertinoIcons.arrow_right_circle_fill),
                      title: Text(
                        "Emergency GROUP",
                        style: defaultFont.copyWith(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  )
                ],
              ),
            );
          }
        });
  }
}
