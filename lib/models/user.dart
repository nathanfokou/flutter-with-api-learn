
import 'package:flutter_application_2/models/user_dob.dart';
import 'package:flutter_application_2/models/user_name.dart';
import 'package:flutter_application_2/models/user_picture.dart';

class User {

  final String gender;
  final String email;
  final String phone;
  final String cell;
  final String nat;
  final UserName name;
  final UserPicture picture;
  final UserDob dob;

  User( {required this.gender,
    required this.email,
    required this.phone,
    required this.cell,
    required this.nat,
    required this.name,
    required this.picture,
    required this.dob
  });

  String get fullName{
     return "${name.title} ${name.first} ${name.last}";
  }

  factory User.fromMap(Map<String, dynamic> e ){

    final name = UserName.fromMap(e["name"]) ;
    final picture = UserPicture.fromMap(e["picture"]);
    final dob = UserDob.fromMap(e["dob"]);

    return User(
      gender: e["gender"],
      email: e["email"],
      phone: e["phone"],
      cell: e["cell"],
      nat: e["nat"],
      name: name,
      picture: picture,
      dob: dob,
    );
  }
}