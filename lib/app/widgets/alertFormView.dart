import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:location/location.dart';
import 'package:sparan/app/constants/fonts.dart';
import 'package:sparan/app/modules/home/controllers/alertController.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../modules/home/controllers/home_controller.dart';
import 'customRoundedBox.dart';
import 'customTextField.dart';
import 'package:country_state_city_pro/country_state_city_pro.dart';

class AlertForm extends StatelessWidget {
  AlertController controller;
  AlertForm({Key? key, required this.controller}) : super(key: key);
  final TextEditingController _vol = TextEditingController();
  static String value = "Zones";
  bool values = false;
  final _todisaster = [
    'Floods',
    'Wildfires',
    'Cyclones',
    'Earthquakes',
    'Landslides',
    'Other'
  ];

  static String value_type_disaster = "Types Of Disasters";

  final _zones = ['Red', 'Orange', 'Green'];
  TextEditingController state = TextEditingController();
  TextEditingController district = TextEditingController();
  TextEditingController city = TextEditingController();
  TextEditingController country = TextEditingController();


  
  Location? location;
  //setting up location
  Future<bool> setupLocation() async {
    if (location == null) {
      location = Location();
    }
    var _serviceEnabled = await location!.serviceEnabled();
    if (!_serviceEnabled) {
      _serviceEnabled = await location!.requestService();
      if (!_serviceEnabled) {
        return false;
      }
    }

    var _permissionGranted = await location!.hasPermission();
    if (_permissionGranted == PermissionStatus.denied) {
      _permissionGranted = await location!.requestPermission();
      if (_permissionGranted != PermissionStatus.granted) {
        return false;
      }
    }
    return true;
  }

  Future<Attachment> onLocationRequest(BuildContext context) async {
    final canSendLocation = await setupLocation();
    if (canSendLocation != true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              "We can't access your location at this time. Did you allow location access?"),
        ),
      );
    }

    final locationData = await location!.getLocation();
    final attachment = Attachment(
      type: 'location',
      uploadState: UploadState.success(),
      extraData: {
        'lat': locationData.latitude,
        'long': locationData.longitude,
      },
    );

    return attachment;
  }

  Future<void> sendMessage(
      BuildContext context, String name, String phone_no) async {
    final client = Get.find<HomeController>().client.value;
    final attachment = await onLocationRequest(context);

    final message = Message(
        text:
            '''Name:$name
            \nPhone No:- $phone_no\n 
            Location:- not added yet
            ''',
        attachments: [attachment]);

    client.sendMessage(message, "all-india-grp", "messaging");
  }

  @override
  Widget build(BuildContext context) {
    double wid = MediaQuery.of(context).size.width;
    double hei = MediaQuery.of(context).size.height;
    String? dropdownvalue;
    return Container(
      child: SingleChildScrollView(
        child: Column(children: [
          SizedBox(
            height: 20,
          ),
          Container(
            height: hei,
            width: wid,
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32))),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 20,
                  ),
                  Obx(() => CheckboxListTile(
                      title: Text("Is Current Location?"),
                      value: controller.isCurrentLocation.value,
                      onChanged: (value) {
                        controller.checkBoxCurrentLocation(value!);
                      })),
                  Obx(() => controller.isCurrentLocation.value
                      ? SizedBox()
                      : Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: CountryStateCityPicker(
                            country: country,
                            state: state,
                            city: city,
                            textFieldInputBorder: UnderlineInputBorder(),
                          ),
                        )),
                  const SizedBox(
                    height: 20,
                  ),
                  Center(
                      child: CustomRoundedBox(
                    width: wid * 0.84,
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    height: 50,
                    child: DropdownButtonFormField<String>(
                        decoration: InputDecoration(border: InputBorder.none),

                        // Initial Value
                        value: dropdownvalue,

                        // Down Arrow Icon
                        icon: const Icon(Icons.keyboard_arrow_down),
                        hint: Text("Type Of Disaster"),
                        // Array list of items
                        items: _todisaster.map((String items) {
                          return DropdownMenuItem(
                            value: items,
                            child: Text(items),
                          );
                        }).toList(),
                        // After selecting the desired option,it will
                        // change button value to selected value
                        onChanged: (String? value) {}),
                  )),
                  SizedBox(
                    height: 20,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Center(
                      child: CustomRoundedBox(
                          width: wid * 0.84,
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          height: 50,
                          child: Row(
                            children: [
                              Text(
                                "Upload photos/vidoes affected areas",
                                style: defaultFont.copyWith(
                                    fontSize: 12, color: Colors.blueGrey),
                              ),
                              Expanded(
                                flex: 4,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    InkWell(
                                        onTap: () {
                                          log("Camera");
                                        },
                                        child: Ink(
                                            color: Colors.blue,
                                            child: Icon(Icons.camera_alt))),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    InkWell(
                                        onTap: () {
                                          log("Attachment");
                                        },
                                        child: Ink(
                                            color: Colors.blue,
                                            child: Icon(Icons.attachment))),
                                  ],
                                ),
                              ),
                            ],
                          ))),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    children: <Widget>[
                      SizedBox(
                        width: 10,
                      ),
                      SizedBox(width: 10),
                      Obx(() => Checkbox(
                            value: controller.checkBoxvalue.value,
                            onChanged: (value) =>
                                controller.checkBoxValue(value!),
                          )),
                      Text(
                        'NDRF supported needed ?',
                        style: TextStyle(fontSize: 17.0),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Center(
                    child: ElevatedButton(
                      child: Text('Create Group & Send Alert',
                          style: defaultFont.copyWith()),
                      style: ButtonStyle(
                          backgroundColor:
                              MaterialStateProperty.all(Colors.red),
                          shape:
                              MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18.0),
                          ))),
                      onPressed: () {
                        sendMessage(context, "Sanket Patil", "7219442303");
                      },
                    ),
                  ),
                  Center(
                    child: TextButton(
                        onPressed: () {
                          controller.deactivateBuzzer();
                          Navigator.pop(context);
                        },
                        child: Text(
                          "Cancel",
                          style: defaultFont.copyWith(fontSize: 16),
                        )),
                  )
                ]),
          ),
        ]),
      ),
    );
  }
}
