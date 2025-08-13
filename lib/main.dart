import 'package:dash_bord/feature/user/bloc/user_bloc/users_bloc.dart';
import 'package:dash_bord/feature/user/bloc/user_bloc/users_event.dart';
import 'package:dash_bord/feature/user/screen/user_screen.dart';
import 'package:dash_bord/domain/service/user_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(BlocProvider(
    create: (context) => UsersBloc()..add(GetAllUserEvent()),
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: UserPage(),
    );
  }
}
