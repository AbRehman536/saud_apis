import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saud_apis/services/auth.dart';
import 'package:saud_apis/services/task.dart';
import 'package:saud_apis/views/auth/login.dart';

import '../../models/task.dart';
import '../../provider/user_token.dart';

class UpdateTask extends StatefulWidget {
  final Task model;
  const UpdateTask({super.key, required this.model});

  @override
  State<UpdateTask> createState() => _UpdateTaskState();
}

class _UpdateTaskState extends State<UpdateTask> {
  TextEditingController descController = TextEditingController();
  bool isLoading = false;
  @override
  void initState(){
    super.initState();
    descController = TextEditingController(
      text: widget.model.description.toString()
    );
  }
  @override
  Widget build(BuildContext context) {
    var userTokenProvider = Provider.of<UserTokenProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Update Task"),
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
              await TaskService().updateTask(
                  token: userTokenProvider.getToken().toString(),
                  description: descController.text,
                  taskID: widget.model.id.toString()
              ).then((val){
                isLoading = false;
                setState(() {});
                showDialog(
                  context: context, builder: (BuildContext context) {
                  return AlertDialog(
                    content: Text("Update Successfully"),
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
          }, child: Text("Update Task"))
        ],
      ),
    );
  }
}
