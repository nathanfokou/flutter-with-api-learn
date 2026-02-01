import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_application_2/services/user_api.dart';
import 'package:http/http.dart' as http;

import '../models/user.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<User> users =[];

  @override
  void initState(){
    super.initState();
    fetchUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Rest API Call",style:TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.lightBlue,
      ),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context,index){
          final user = users[index];

          /* final email = user['email'];
          final imageUrl = user['picture']['thumbnail'];
          final email = user.email;*/

          return ListTile(
            leading: ClipRRect(
              borderRadius : BorderRadius.circular(100),
              child: Image.network(user.picture.thumbnail),
            ),
            title: Text('${index + 1} - ${user.fullName}',
                style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(user.email) ,
          );
        },

      ),
      // floatingActionButton:FloatingActionButton(onPressed: fetchUsers),
    );
  }
  Future <void>  fetchUsers() async {
    final response  = await UserApi.fetchUsers();
    setState(() {
      users = response;
    });
  }


}

