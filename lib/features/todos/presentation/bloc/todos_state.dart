part of 'todos_bloc.dart';

// abstract class TodosState extends Equatable {
//   const TodosState();

//   @override
//   List<Object> get props => [];
// }
// class TodosInitial extends TodosState {}

enum TodosStatus { initial, loading, success, failure }

final class TodosState extends Equatable {
  const TodosState({
    this.status = .initial,
    this.todos = const [],
    this.failure,
  });

  final TodosStatus status;
  final List<Todo> todos;
  final Failure? failure;

  TodosState copyWith({
    TodosStatus? status,
    List<Todo>? todos,
    // 使用函数方式赋值是为了清空 failure
    // 例如：
    //  state.copyWith(status: .success, failure: null)
    // 这种写法会导致，state还是保留着上一个状态的failure【null ?? this.failure】
    // 函数式清空就不会存在该问题： 
    //  state.copyWith(status: .success, failure () => null)
    Failure Function()? failure,
  }) => TodosState(
    status: status ?? this.status,
    todos: todos ?? this.todos,
    failure: failure != null ? failure() : this.failure,
  );

  @override
  List<Object?> get props => [status, todos, failure];
}
