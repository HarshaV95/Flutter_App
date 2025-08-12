import 'package:equatable/equatable.dart';

abstract class HomeState extends Equatable {
  const HomeState();
  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoadInProgress extends HomeState {}

class HomeLoadSuccess extends HomeState {
  final List<dynamic> images;
  const HomeLoadSuccess(this.images);
  @override
  List<Object?> get props => [images];
}

class HomeLoadFailure extends HomeState {
  final String error;
  const HomeLoadFailure(this.error);
  @override
  List<Object?> get props => [error];
}
