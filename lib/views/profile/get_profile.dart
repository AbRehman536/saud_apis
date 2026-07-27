import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saud_apis/views/profile/update_profile.dart';

import '../../provider/user_token.dart';

class GetProfile extends StatelessWidget {
  const GetProfile({super.key});

  @override
  Widget build(BuildContext context) {
    var userTokenProvider = Provider.of<UserTokenProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Text("Name : ${userTokenProvider.getUser()!.user!.name.toString()}"),
          Text("Email : ${userTokenProvider.getUser()!.user!.email.toString()}"),
          ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=> UpdateProfile()));
          }, child: Text("Update Profile"))
        ],
      ),
    );
  }
}
