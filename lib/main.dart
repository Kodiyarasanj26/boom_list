import 'package:book_list/features/book_list/bloc/book_list_event.dart';
import 'package:book_list/features/book_list/view/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/book_list/bloc/book_list_bloc.dart';
import 'features/book_list/view/screens/book_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BookListBloc()..add(LoadBooks()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Book List App',
        theme: ThemeData(
          primarySwatch: Colors.deepPurple,
          useMaterial3: true,
        ),
        home:  SplashScreen(),
      ),
    );
  }
}
