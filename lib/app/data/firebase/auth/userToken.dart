import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class UserToken {
  Future<TokenResponse?> getUserToken(String uid) async {
    try {
      var headers = {'Content-Type': 'application/json'};
      var request = http.Request(
          'POST',
          Uri.parse(
              'https://xwfgqx3qthjkw4qtltto7xudla0kfmov.lambda-url.ap-south-1.on.aws/'));
      request.body = json.encode({"uname": uid});
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();
      final token = await response.stream.bytesToString();
      return TokenResponse(response: token, error: null);
    } on HttpException catch (ex) {
      return TokenResponse(response: null, error: ex.message);

    }
  }
  
}

class TokenResponse {
  String? response;
  String? error;

  TokenResponse({this.response, this.error});
}

void main(List<String> args) async {
  UserToken token = UserToken();
  final tok = await token.getUserToken("pranav");
  print(tok!.response.toString());
}
