import 'package:auto_route/auto_route.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/features/todos/domain/entities/todo.dart';
import 'package:flutter_clean_architecture/features/todos/presentation/bloc/todos_bloc.dart';
import 'package:flutter_clean_architecture/l10n/failure_mapper.dart';
import 'package:flutter_clean_architecture/l10n/l10n.dart';

@RoutePage()
class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<TodosBloc>()..add(const TodosRequested()),
      child: const TodoView(),
    );
  }
}

class TodoView extends StatelessWidget {
  const TodoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo Page')),
      body: BlocConsumer<TodosBloc, TodosState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.status == .success) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                const SnackBar(
                  content: Text('success'),
                  behavior: .floating,
                ),
              );
          }
          if (state.status == .failure) {
            if (state.failure case final failure?) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(failure.localized(context.l10n)),
                    behavior: .floating,
                  ),
                );
            }
          }
        },
        buildWhen: (previous, current) => previous.status != current.status,
        builder: (context, state) {
          return switch (state.status) {
            .success || .failure => ListView.builder(
              itemCount: state.todos.length,
              itemBuilder: (context, index) {
                final todo = state.todos[index];
                return ListTile(
                  key: ValueKey(todo.id),
                  leading: Text(todo.id.toString()),
                  title: Text(todo.todo),
                  subtitle: Text('Completed: ${todo.completed}'),
                  // trailing: Text(todo.userId.toString()),
                  trailing: IconButton(
                    onPressed: () {
                      context.read<TodosBloc>().add(TodosItemDeleted(todo));
                    },
                    icon: const Icon(Icons.delete_outline_outlined),
                  ),
                );
              },
            ),
            .loading => const Center(
              child: CircularProgressIndicator(),
            ),
            .initial => const Center(
              child: Text(
                'Initial',
                style: TextStyle(fontSize: 68),
              ),
            ),
          };
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<TodosBloc>().add(
            const TodosItemAdded(
              Todo(
                id: 222,
                todo: 'Some new todo',
                completed: false,
                userId: 152,
              ),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
