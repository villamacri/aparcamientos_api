import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'repositories/aparcamiento_repository.dart';
import 'blocs/aparcamiento_bloc.dart';
import 'ui/aparcamientos_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aparcamientos Valencia',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: RepositoryProvider(
        create: (context) => AparcamientoRepository(),
        child: BlocProvider(
          create: (context) => AparcamientoBloc(
            RepositoryProvider.of<AparcamientoRepository>(context),
          )..add(FetchAparcamientos()), // Lanzamos el evento nada más crear el Bloc
          child: const AparcamientosScreen(),
        ),
      ),
    );
  }
}