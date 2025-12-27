import 'package:get/get.dart';
import 'package:sparan/app/modules/home/controllers/home_controller.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class GroupController extends GetxController {
  final controller = Get.put(HomeController());

  Future<Channel> get channel => AllIndiaGRP();

  Future<Channel> AllIndiaGRP() async {
    StreamChatClient client = controller.client.value;
    final channel = client.channel(
      'messaging',
      id: 'all-india-grp',
    );

    await channel.watch();

    return channel; 
  }
}
