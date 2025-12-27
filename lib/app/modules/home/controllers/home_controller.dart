import 'package:get/get.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../../../constants/credentials.dart';
import 'loadingState.dart';

class HomeController extends GetxController {
  //intiallizing the initial index of page as 0 for bottom navigation bar in home
  RxInt currentPageIndex = 0.obs;

  void changePageIndex(int index) {
    currentPageIndex.value = index;
  }

  Rx<LoadingState> loadingState = LoadingState.loading.obs;
  //creating for connecting client to the stream chat

  Rx<StreamChatClient> client = StreamChatClient(API_KEY, logLevel: Level.INFO).obs;

  connectUser() async {
    // final user = await userRepo.getUserData();
    // final sparanUser = user!.user;
    // final tempToken =
    //     "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoic2Fua2V0In0.w8mWjxZBBnGGi5PAVG9zHNDhyDdxSB6E37i3s6hOWjc";
    await client.value.connectUser(
        User(id: USER_ID, extraData: {"name": "Sanket"}), USER_TOKEN);
    loadingState.value = LoadingState.completed;
  }

  @override
  void onInit() {
    connectUser();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {}
}
