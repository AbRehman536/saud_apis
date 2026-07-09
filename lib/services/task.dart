import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:saud_apis/models/taskListing.dart';

class TaskService{

  String baseURL = "https://todo-nu-plum-19.vercel.app";
  ///Create Task
  ///Update Task
  ///Delete Task
  ///Get Completed Task
  ///Get InCompleted Task
  ///Get All Task
  ///Mark as Completed Task
  ///Filter Task
  Future<TaskListingModel> filterTask({
    required String startDate,
    required String endDate,
    required String token,
  })async{
    try{
      http.Response response =
      await http.get(
          Uri.parse("$baseURL/todos/filter?startDate=$startDate&endDate=$endDate&="),
          headers: {
            'Authorization': token
          },
      );
      if(response.statusCode == 200 || response.statusCode == 201){
        return TaskListingModel.fromJson(jsonDecode(response.body));
      }
      else{
        throw Exception("Failed to Filter Task");
      }
    }catch(e){
      throw e.toString();
    }
  }
  ///Search Task
  Future<TaskListingModel> searchTask({
    required String keyword,
    required String token,
  })async{
    try{
      http.Response response =
      await http.get(
        Uri.parse("$baseURL/todos/search?keywords=$keyword"),
        headers: {
          'Authorization': token
        },
      );
      if(response.statusCode == 200 || response.statusCode == 201){
        return TaskListingModel.fromJson(jsonDecode(response.body));
      }
      else{
        throw Exception("Failed to Search Task");
      }
    }catch(e){
      throw e.toString();
    }
  }
}