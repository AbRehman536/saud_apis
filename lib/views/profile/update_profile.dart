import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saud_apis/services/auth.dart';

import '../../provider/user_token.dart';

class UpdateProfile extends StatefulWidget {
  const UpdateProfile({super.key});

  @override
  State<UpdateProfile> createState() => _UpdateProfileState();
}

class _UpdateProfileState extends State<UpdateProfile> {
  TextEditingController nameController = TextEditingController();
  bool isLoading = false;
  @override
  void initState(){
    var userTokenProvider = Provider.of<UserTokenProvider>(context, listen: false);
    super.initState();
    if(userTokenProvider.getUser()?.user?.name != null){
      nameController.text = userTokenProvider.getUser()!.user!.name.toString();
    }
  }
  @override
  Widget build(BuildContext context) {
    var userTokenProvider = Provider.of<UserTokenProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Update Profile"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          TextField(
            controller: nameController,
            decoration: InputDecoration(
                hint: Text("Enter your Name"),
                border: OutlineInputBorder()
            ),
          ),
          isLoading? Center(child: CircularProgressIndicator(),)
              :ElevatedButton(onPressed: ()async{
                try{
                  isLoading = true;
                  setState(() {});
                  bool success =
                  await AuthService().updateUser(
                      token: userTokenProvider.getToken().toString(),
                      name: nameController.text);
                  if(success){
                    var updateUser = await AuthService()
                        .getUser(token: userTokenProvider.getToken().toString());
                    userTokenProvider.setUser(updateUser);
                    isLoading = false;
                    setState(() {});
                    showDialog(context: context, builder: (BuildContext context) {
                      return AlertDialog(
                        content: Text("Profile Updated Successfully"),
                        actions: [
                          TextButton(onPressed: (){
                            Navigator.pop(context);
                            Navigator.pop(context);
                          }, child: Text("Okay"))
                        ],
                      );
                    },);
                  }
                }catch(e){
                  isLoading = false;
                  setState(() {});
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(e.toString())));
                }
          }, child: Text("Update Profile"))
        ],
      ),
    );
  }
}
