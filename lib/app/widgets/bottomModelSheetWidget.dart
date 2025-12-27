import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'customgridBox.dart';

class BottomModelSheetWidget extends StatelessWidget {
  const BottomModelSheetWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            AutoSizeText(
              "Utilities",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            SizedBox(
              height: 12,
            ),
            InkWell(
              onTap: () {},
              child: Container(
                height: height * 0.2,
                width: width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                  boxShadow: [
                    BoxShadow(
                        color: Color.fromARGB(13, 0, 0, 0),
                        offset: Offset(4, 4),
                        blurRadius: 20)
                  ],
                  color: Color.fromARGB(255, 255, 255, 255),
                ),
                child: Stack(
                  children: [
                    Positioned(
                        left: 10,
                        top: 10,
                        child: Text(
                          "Disater Prevention Booklet",
                          style: TextStyle(
                              color: Colors.blueGrey,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        )),
                    Positioned(
                      right: -40,
                      bottom: -130,
                      child: Icon(
                        Icons.note_outlined,
                        color: Colors.blueGrey.withOpacity(0.6),
                        size: 300,
                      ),
                    )
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Flexible(
                child: GridView(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10),
              children: [
                InkWell(
                  onTap: () {},
                  child: CustomGridBox(
                    color: Colors.green,
                    title: "News",
                    iconSize: 150,
                    icon: CupertinoIcons.news,
                    iconPosition: IconPosition(left: -40, bottom: -20),
                  ),
                ),
                InkWell(
                  onTap: () {
                    //Get.toNamed(Routes.VIDEOS_VIEW);
                  },
                  child: CustomGridBox(
                    color: Colors.red,
                    title: "Videos",
                    icon: CupertinoIcons.play_rectangle,
                    iconPosition: IconPosition(left: -40, bottom: -26),
                  ),
                ),

                InkWell(
                  onTap: () {
                    //Get.toNamed(Routes.STATISTICS_VIEW);
                  },
                  child: CustomGridBox(
                    title: "Statistics",
                    icon: Icons.analytics_outlined,
                    color: Colors.purple,
                    iconPosition: IconPosition(left: -40, bottom: -30),
                  ),
                ),

                InkWell(
                  onTap: () {
                    // Get.toNamed(Routes.EMERGENCY_CONTACT_VIEW);
                  },
                  child: CustomGridBox(
                    title: "Emergency\nContacts",
                    icon: Icons.contact_phone_outlined,
                    color: Colors.orange,
                    iconSize: 160,
                    iconPosition: IconPosition(left: -32, bottom: -32),
                  ),
                )
                //CustomGridBox(title: "Statistics", icon: , color: color)
              ],
            )),
            SizedBox(
              height: 16,
            ),
            Container(
              height: height * 0.2,
              width: width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
                boxShadow: [
                  BoxShadow(
                      color: Color.fromARGB(13, 0, 0, 0),
                      offset: Offset(4, 4),
                      blurRadius: 20)
                ],
                color: Color.fromARGB(255, 255, 255, 255),
              ),
              child: Stack(
                children: [
                  Positioned(
                      left: 10,
                      top: 10,
                      child: Text(
                        "Disater Prevention Booklet",
                        style: TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      )),
                  Positioned(
                    right: -40,
                    bottom: -130,
                    child: Icon(
                      Icons.note_outlined,
                      color: Colors.blueGrey.withOpacity(0.6),
                      size: 300,
                    ),
                  )
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("Close")),
                TextButton(onPressed: () {}, child: Text("Help?")),
              ],
            )
          ],
        ));
  }
}
