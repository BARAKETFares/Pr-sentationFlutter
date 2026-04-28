import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/login/cubit/login_cubit.dart';
import 'features/login/repository/auth_repository.dart';
import 'features/login/ui/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Drop Login',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF06C167)),
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (_) => LoginCubit(
          authRepository: AuthRepository(),
        ),
        child: const LoginPage(),
      ),
    );
  }
}
