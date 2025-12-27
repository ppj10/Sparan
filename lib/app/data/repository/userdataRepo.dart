

import 'package:sparan/app/data/models/userModel.dart';
import 'package:get_storage/get_storage.dart';

class UserDataRepo {
  

  GetStorage _storage = GetStorage();
  //store user data
  storeUserData(SparanUser sparanUser) async {

   // await  _storage.remove(UserType.user);
     await _storage.write(UserType.user, sparanUser.toMap());
     await  _storage.save();
  
  }

  

  Future<UserRepoResponse?> getUserData() async {
    if (_storage.hasData(UserType.user)) {
      final data = _storage.read<Map<String, dynamic>>(UserType.user);
      final response = SparanUser.fromMap(data!);
      return UserRepoResponse(user: response, error: null);
    } else {
      return UserRepoResponse(user: null, error: "No user found");
    }
  }

  //delete user data
  deleteUserData() {}
}

class UserType {
  static const user = "sparanUser";
}

class UserRepoResponse {
  SparanUser? user;
  String? error;
  UserRepoResponse({
    this.user,
    this.error,
  });
}
