
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class UserApi {
  static Future <List<User> >  fetchUsers() async{
    const url="https://randomuser.me/api/?results=20";
    final uri = Uri.parse(url);
    final response = await http.get(uri);
    final body = response.body;
    final json = jsonDecode(body);
    final results = json["results"] as List<dynamic>;
    final users = results.map((e){
      return User.fromMap(e);
     }).toList();

    return users;



   /* final users = results.map((e){

      final name = UserName(
          title: e["name"]["title"] ,
          first: e["name"]["first"],
          last: e["name"]["last"]
      );

      final picture = UserPicture(
          large: e["picture"]["large"] ,
          medium: e["picture"]["medium"],
          thumbnail: e["picture"]["thumbnail"]
      );

      final date =  e["dob"]["date"]  ;

      final dob = UserDob(
        date:DateTime.parse(date),
        age: e["dob"]["age"],
      );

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
    }).toList();


   return users;*/

  }
}