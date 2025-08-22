import 'package:dash_bord/domain/service/auth_service.dart' show initgetit;
import 'package:dash_bord/feature/auth/bloc/login_bloc.dart';
import 'package:dash_bord/feature/auth/screen/login_screen.dart';
import 'package:dash_bord/feature/kitchen/bloc/kitchen_bloc.dart';
import 'package:dash_bord/feature/kitchen/bloc/kitchen_event.dart';
import 'package:dash_bord/feature/kitchen/screen/Kitchen_screen.dart';
import 'package:dash_bord/feature/order/bloc/main_dash_bloc.dart';
import 'package:dash_bord/feature/order/bloc/main_dash_event.dart';
import 'package:dash_bord/feature/order/bloc/order_bloc.dart';
import 'package:dash_bord/feature/order/bloc/order_event.dart';
import 'package:dash_bord/feature/order/screen/order_screen.dart';
import 'package:dash_bord/feature/order/screen/statistics_screen.dart';
import 'package:dash_bord/feature/user/bloc/user_bloc/users_bloc.dart';
import 'package:dash_bord/feature/user/bloc/user_bloc/users_event.dart';
import 'package:dash_bord/feature/user/screen/user_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'feature/auth/screen/logout_screen.dart';

void main()async {
  await initgetit();
  runApp(MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (context) => UsersBloc()..add(GetAllUserEvent()),
      ),
      BlocProvider(
        create: (context) => KitchenBloc()..add(GetAllKitchenEvent()),
      ),
      BlocProvider(
        create: (context) => OrderBloc()..add(GetOrderEvent()),
      ),
       BlocProvider(
        create: (context) => MainDashBloc()..add(GetMainDashEvent()),
      ),
       BlocProvider(
        create: (context) => LoginBloc(),
      ),
    ],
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
      initialRoute: '/login',
      routes: {
        '/users': (context) => const UserPage(),
        '/order': (context) => const OrdersPage(),
        '/kitchen': (context) => const KitchenPage(),
        '/dash': (context) =>  Dash_main(),
         '/login': (context) =>  Login_page(),
         '/logout': (context) =>  LogoutConfirmationPage(),
      },
    );
  }
}
