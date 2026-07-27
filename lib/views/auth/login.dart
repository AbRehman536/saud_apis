import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saud_apis/provider/user_token.dart';
import 'package:saud_apis/services/auth.dart';
import 'package:saud_apis/views/auth/register.dart';
import 'package:saud_apis/views/task/get_all_task.dart';

class LoginUser extends StatefulWidget {
  const LoginUser({super.key});

  @override
  State<LoginUser> createState() => _LoginUserState();
}

class _LoginUserState extends State<LoginUser> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    var userTokenProvider = Provider.of<UserTokenProvider>(context);
    return Scaffold(
      appBar:AppBar(
        title: Text("Login"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          TextField(
            controller: emailController,
            decoration: InputDecoration(
                hint: Text("Enter your Email"),
                border: OutlineInputBorder()
            ),
          ),
          SizedBox(height: 10,),
          TextField(
            controller: passwordController,
            decoration: InputDecoration(
                hint: Text("Enter your Password"),
                border: OutlineInputBorder()
            ),
          ),
          SizedBox(height: 10,),
          isLoading ? Center(child: CircularProgressIndicator(),)
              :ElevatedButton(onPressed: ()async{
                try{
                  isLoading = true;
                  setState(() {});
                  await AuthService().loginUser(
                      email: emailController.text,
                      password: passwordController.text)
                      .then((val)async{
                        userTokenProvider.setToken(val.token.toString());
                        await AuthService().getUser(token: val.token.toString())
                        .then((value){
                          userTokenProvider.setUser(value);
                          isLoading = false;
                          setState(() {});
                          showDialog(
                            context: context, builder: (BuildContext context) {
                            return AlertDialog(
                              content: Text("Login Successfully"),
                              actions: [
                                TextButton(onPressed: (){
                                  Navigator.push(context, MaterialPageRoute(builder: (context)=> GetAllTask()));
                                }, child: Text("Okay"))
                              ],
                            );
                          },);
                        });
                  });
                }catch(e){
                  isLoading = false;
                  setState(() {});
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(e.toString())));
                }
          }, child: Text("Login")),
          ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=> RegisterUser()));
          }, child: Text("Register"))
        ],
      ),
    );
  }
}
