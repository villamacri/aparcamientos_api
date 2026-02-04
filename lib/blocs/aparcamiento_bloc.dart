import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/aparcamiento.dart';
import '../repositories/aparcamiento_repository.dart';

abstract class AparcamientoEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchAparcamientos extends AparcamientoEvent {}

abstract class AparcamientoState extends Equatable {
  @override
  List<Object> get props => [];
}

class AparcamientoInitial extends AparcamientoState {}
class AparcamientoLoading extends AparcamientoState {}
class AparcamientoLoaded extends AparcamientoState {
  final List<Aparcamiento> aparcamientos;
  AparcamientoLoaded(this.aparcamientos);
  
  @override
  List<Object> get props => [aparcamientos];
}
class AparcamientoError extends AparcamientoState {
  final String message;
  AparcamientoError(this.message);
  
  @override
  List<Object> get props => [message];
}

class AparcamientoBloc extends Bloc<AparcamientoEvent, AparcamientoState> {
  final AparcamientoRepository repository;

  AparcamientoBloc(this.repository) : super(AparcamientoInitial()) {
    on<FetchAparcamientos>((event, emit) async {
      emit(AparcamientoLoading());
      try {
        final aparcamientos = await repository.getAparcamientos();
        emit(AparcamientoLoaded(aparcamientos));
      } catch (e) {
        emit(AparcamientoError(e.toString()));
      }
    });
  }
}