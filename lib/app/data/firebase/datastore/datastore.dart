import 'dart:convert';

import 'package:sparan/app/data/models/userModel.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';


class Datastore {
  FirebaseDatabase _database = FirebaseDatabase.instance;

  Future<DataResponse> getVolunteerDetail(String uid) async {
    SparanUser? user;
    String? error;
    try {
      await _database.ref("volunteers").child(uid).get().then((value) {
        final invalidMap = value.value;
        final data =
            json.decode(json.encode(invalidMap)) as Map<String, dynamic>;
        ;
        user = SparanUser.fromMap(data);
      });
    } on FirebaseException catch (ex) {
      error = ex.message;
      // return DataResponse(user: null, error: ex.message);
    }
    return DataResponse(user: user, error: error);
  }
}

class DataResponse {
  SparanUser? user;
  String? error;

  DataResponse({this.user, this.error});
}
