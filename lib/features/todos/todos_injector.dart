import 'package:core/core.dart';
import 'package:flutter_clean_architecture/features/todos/data/datasources/remote/todo_data_source.dart';
import 'package:flutter_clean_architecture/features/todos/data/repositories/todo_repository_impl.dart';
import 'package:flutter_clean_architecture/features/todos/domain/repositories/todo_repository.dart';
import 'package:flutter_clean_architecture/features/todos/domain/usecases/add_todo_usecase.dart';
import 'package:flutter_clean_architecture/features/todos/domain/usecases/delete_todo_usecase.dart';
import 'package:flutter_clean_architecture/features/todos/domain/usecases/fetch_todos_usecase.dart';
import 'package:flutter_clean_architecture/features/todos/domain/usecases/update_todo_usecase.dart';
import 'package:flutter_clean_architecture/features/todos/presentation/bloc/todos_bloc.dart';

void initTodosInjector() {
  sl
    ..registerLazySingleton<TodoRemoteDataSource>(
      () => TodoRemoteDataSource(sl<BaseHttpClient>().dio),
    )
    ..registerLazySingleton<TodoRepository>(
      () => TodoRepositoryImpl(dataSource: sl<TodoRemoteDataSource>()),
    )
    ..registerLazySingleton<FetchTodosUsecase>(
      () => FetchTodosUsecase(sl<TodoRepository>()),
    )
    ..registerLazySingleton<AddTodoUsecase>(
      () => AddTodoUsecase(sl<TodoRepository>()),
    )
    ..registerLazySingleton<DeleteTodoUsecase>(
      () => DeleteTodoUsecase(sl<TodoRepository>()),
    )
    ..registerLazySingleton<UpdateTodoUsecase>(
      () => UpdateTodoUsecase(sl<TodoRepository>()),
    )
    ..registerFactory<TodosBloc>(
      () => TodosBloc(
        fetchTodoUsecase: sl<FetchTodosUsecase>(),
        addTodoUsecase: sl<AddTodoUsecase>(),
        deleteTodoUsecase: sl<DeleteTodoUsecase>(),
        updateTodoUsecase: sl<UpdateTodoUsecase>(),
      ),
    );
}
