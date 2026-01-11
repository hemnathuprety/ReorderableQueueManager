import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  @override
  List<Object?> get props => [];
}

class BaseResponseFailure extends Failure {
  final String message;

  BaseResponseFailure({required this.message});
}
