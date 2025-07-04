import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'core/network/injection.dart';
import 'features/home/presentation/bloc/movie_bloc.dart';
import 'features/home/presentation/pages/dashboard.dart';

void main() async{
  final dotenv = DotEnv();
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MultiBlocProvider(
        providers: [
          BlocProvider<MovieBloc>(
            create: (BuildContext context) => sl<MovieBloc>(), // from get_it
          ),
        ],
        child: Dashboard(), // can also navigate to Dashboard where MovieBloc is available
      ),
    );
  }
}
