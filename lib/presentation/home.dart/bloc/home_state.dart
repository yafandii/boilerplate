part of 'home_bloc.dart';

class HomeState extends Equatable {
  final FormzSubmissionStatus status;

  const HomeState({
    this.status = FormzSubmissionStatus.initial,
  });

  HomeState copyWith({FormzSubmissionStatus? status}) => HomeState(
        status: status ?? this.status,
      );

  @override
  List<Object?> get props => [
        status,
      ];
}
