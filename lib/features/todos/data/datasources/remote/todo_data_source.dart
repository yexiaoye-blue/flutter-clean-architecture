import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_clean_architecture/features/todos/data/dtos/todo_response.dart';
import 'package:flutter_clean_architecture/features/todos/data/models/todo_model.dart';
import 'package:retrofit/retrofit.dart';

part 'todo_data_source.g.dart';

@RestApi(baseUrl: '/todos')
abstract class TodoRemoteDataSource {
  factory TodoRemoteDataSource(Dio dio, {String? baseUrl}) =
      _TodoRemoteDataSource;

  @GET('')
  @UseCallAdapter(ErrorHandleAdapter)
  Future<TodoResponse> todos();

  @POST('/add')
  Future<void> addTodo(@Body() TodoModel todoModel);

  @PATCH('/{id}')
  Future<TodoModel> updateTodo(
    @Path() int id,
    @Body() Map<String, dynamic> body,
  );

  @DELETE('/{id}')
  Future<void> deleteTodo(@Path() int id);
}
