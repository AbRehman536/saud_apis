import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:saud_apis/models/task.dart';
import 'package:saud_apis/models/taskListing.dart';

class TaskService{

  String baseURL = "https://todo-nu-plum-19.vercel.app";
  ///Create Task
  Future<TaskModel> createTask({
    required String token,
    required String description,
}) async {
    try{
      http.Response response =
      await http.post(
        Uri.parse("$baseURL/todos/add"),
        headers: {
          'Authorization': token,
          'Content-Type': 'application/json'
        },
        body: jsonEncode({
          "description": description
        })
      );
      if(response.statusCode == 200 || response.statusCode == 201){
        return TaskModel.fromJson(jsonDecode(response.body));
      }
      else{
        throw Exception("Failed to Create");
      }
    }catch(e){
      throw e.toString();
    }
  }
  ///Update Task
  Future<TaskModel> updateTask({
    required String token,
    required String taskID,
    required String description,
    required bool complete,
  }) async {
    try{
      http.Response response =
      await http.patch(
          Uri.parse("$baseURL/todos/update/$taskID"),
          headers: {
            'Authorization': token,
            'Content-Type': 'application/json'
          },
          body: jsonEncode({
            "description": description,
            "complete": complete
          })
      );
      if(response.statusCode == 200 || response.statusCode == 201){
        return TaskModel.fromJson(jsonDecode(response.body));
      }
      else{
        throw Exception("Failed to Update");
      }
    }catch(e){
      throw e.toString();
    }
  }
  ///Delete Task
  Future<TaskModel> deleteTask({
    required String token,
    required String taskID,
  }) async {
    try{
      http.Response response =
      await http.delete(
          Uri.parse("$baseURL/todos/delete/$taskID"),
          headers: {
            'Authorization': token,
          },
      );
      if(response.statusCode == 200 || response.statusCode == 201){
        return TaskModel.fromJson(jsonDecode(response.body));
      }
      else{
        throw Exception("Failed to Delete");
      }
    }catch(e){
      throw e.toString();
    }
  }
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