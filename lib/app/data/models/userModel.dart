import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class SparanUser {
  String uid;
  String? image;
  String email;
  String name;
  String? username;
  String? userToken;
  SparanUser({
    required this.uid,
    this.image,
    required this.email,
    required this.name,
    this.userToken,
    this.username
  });

  SparanUser copyWith({
    String? uid,
    String? image,
    String? email,
    String? name,
    String? username,
    String? userToken
  }) {
    return SparanUser(
      uid: uid ?? this.uid,
      image: image ?? this.image,
      email: email ?? this.email,
      name: name ?? this.name,
      username: username ?? this.username,
      userToken: userToken?? this.userToken
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'uid': uid,
      'image': image,
      'email': email,
      'name': name,
      'username': username,
    };
  }

  factory SparanUser.fromMap(Map<String, dynamic> map) {
    return SparanUser(
      uid: map['uid'] as String,
      image: map['image'] != null ? map['image'] as String : null,
      email: map['email'] as String,
      name: map['name'] as String,
      username: map['username'] != null ? map['username'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory SparanUser.fromJson(String source) =>
      SparanUser.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'SparanUser(uid: $uid, image: $image, email: $email, name: $name, username: $username)';
  }

  @override
  bool operator ==(covariant SparanUser other) {
    if (identical(this, other)) return true;

    return other.uid == uid &&
        other.image == image &&
        other.email == email &&
        other.name == name &&
        other.username == username;
  }

  @override
  int get hashCode {
    return uid.hashCode ^
        image.hashCode ^
        email.hashCode ^
        name.hashCode ^
        username.hashCode;
  }
}
