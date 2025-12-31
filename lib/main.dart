import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_practice/bloc/favourite_bloc.dart';
import 'package:flutter_bloc_practice/inse_bloc/inse_bloc.dart';
import 'package:flutter_bloc_practice/repository/favourite_repositort.dart';
import 'package:flutter_bloc_practice/ui/add_screen.dart';
import 'package:flutter_bloc_practice/ui/favourite_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(providers: [
      BlocProvider(create: (_) => FavouriteBloc(FavouriteRepository())),
      BlocProvider(create: (_)=>InseBloc()),
    ],
        child: MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.dark(),
        useMaterial3: true,
      ),
      home: const ToDoScreen(),
    ));
  }
}

