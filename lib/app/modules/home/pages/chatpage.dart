import 'package:flutter/material.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import 'channelPage.dart';

class ChatPage extends StatelessWidget{
  StreamChatClient client;
  Channel channel;

  ChatPage({required this.client, required this.channel});
  @override
  Widget build(BuildContext context) {  
    return MaterialApp(  
      home: Scaffold(  
        appBar: AppBar(  
            title: Text('Rakshak'),  
        ),  
        body: Center(  
          child: Column(  
            children: <Widget>[  
              Image.asset('assets/chat.jpg'),  
              
            ],  
          ),  
        ),  
      ),  
    );  
  }
}
