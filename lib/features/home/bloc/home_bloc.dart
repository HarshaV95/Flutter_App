import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_event.dart';
import 'home_state.dart';
import '../repository/home_repository.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository repository;
  HomeBloc(this.repository) : super(HomeInitial()) {
    on<HomeRequested>(_onRequested);
  }

  Future<void> _onRequested(
    HomeRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoadInProgress());
    try {
      final images = await repository.fetchImages();
      emit(HomeLoadSuccess(images));
    } catch (e) {
      emit(HomeLoadFailure(e.toString()));
    }
  }
}
