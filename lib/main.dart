import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tp_synchronisation_bloc/feature/user/user_event.dart';
import 'data/fake_database.dart';
import 'data/sync_repository.dart';
import 'feature/user/user_bloc.dart';
import 'feature/notifications/notifications_cubit.dart';
import 'home/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = FakeSyncRepository(FakeDatabase());

    return MultiRepositoryProvider(
      providers: [RepositoryProvider<SyncRepository>.value(value: repo)],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (ctx) => UserBloc(repo)..add(const UserRequested()),
          ),
          BlocProvider(create: (ctx) => NotificationsCubit(repo)),
        ],
        child: MaterialApp(
          title: 'Synchronisation TP',
          theme: ThemeData(primarySwatch: Colors.blue),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
