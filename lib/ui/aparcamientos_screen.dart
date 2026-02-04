import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/aparcamiento_bloc.dart';

class AparcamientosScreen extends StatelessWidget {
  const AparcamientosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aparcamientos Bici Valencia')),
      body: BlocBuilder<AparcamientoBloc, AparcamientoState>(
        builder: (context, state) {
          if (state is AparcamientoLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is AparcamientoLoaded) {
            return ListView.builder(
              itemCount: state.aparcamientos.length,
              itemBuilder: (context, index) {
                final bici = state.aparcamientos[index];
                return ListTile(
                  leading: const Icon(Icons.pedal_bike),
                  title: Text(bici.tipo),
                  subtitle: Text('Plazas: ${bici.plazas}'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                );
              },
            );
          } else if (state is AparcamientoError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return const Center(child: Text('Pulsa para cargar'));
        },
      ),
    );
  }
}