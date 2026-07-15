import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saud_apis/services/auth.dart';
import 'package:saud_apis/services/task.dart';
import 'package:saud_apis/views/auth/login.dart';

import '../../provider/user_token.dart';

class CreateTask extends StatefulWidget {
  const CreateTask({super.key});

  @override
  State<CreateTask> createState() => _CreateTaskState();
}

class _CreateTaskState extends State<CreateTask> {
  TextEditingController descController = TextEditingController();
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    var userTokenProvider = Provider.of<UserTokenProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Create Task"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          TextField(
            controller: descController,
            decoration: InputDecoration(
                hint: Text("Add Description"),
                border: OutlineInputBorder()
            ),
          ),
          SizedBox(height: 10,),
          isLoading ? Center(child: CircularProgressIndicator(),)
              :ElevatedButton(onPressed: ()async{
            try{
              isLoading = true;
              setState(() {});
              await TaskService().createTask(
                  token: userTokenProvider.getToken().toString(),
                  description: descController.text
                  ).then((val){
                isLoading = false;
                setState(() {});
                showDialog(
                  context: context, builder: (BuildContext context) {
                  return AlertDialog(
                    content: Text("Create Successfully"),
                    actions: [
                      TextButton(onPressed: (){
                        Navigator.pop(context);
                        Navigator.pop(context);
                      }, child: Text("Okay"))
                    ],
                  );
                },);
              });
            }catch(e){
              isLoading = false;
              setState(() {});
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(e.toString())));
            }
          }, child: Text("Create Task"))
        ],
      ),
    );
  }
}
