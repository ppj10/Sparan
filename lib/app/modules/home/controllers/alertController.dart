import 'package:audioplayers/audioplayers.dart';
import 'package:get/get.dart';

class AlertController extends GetxController {
  //operations related to buzzer

  //initializing the state of the buzzer
  RxBool isActivated = false.obs;

  //method to activate the buzzer
  void activateBuzzer() {
    isActivated.value = true;
  }

  //method to deactivate the buzzer
  void deactivateBuzzer() {
    isActivated.value = false;
  }

  //method to play the sound of the buzzer
  void playSound() async {
    final audioPlayer = AudioPlayer();
    await audioPlayer.play(
      AssetSource("sounds/buzzer.mp3"),
    );
    Future.delayed(Duration(seconds: 1), () {
      audioPlayer.stop();
    });
  }

  //operation related to alertform
  RxBool checkBoxvalue = false.obs;

  //checking for the current location
  RxBool isCurrentLocation = true.obs;

  void checkBoxCurrentLocation(bool value) {
    isCurrentLocation.value = value;
  }

  void checkBoxValue(bool value) {
    checkBoxvalue.value = value;
  }

  //setting up the location
  
}
