import '../../../domain/model/order/statistics_model.dart';

class MainDashState {}

final class MainDashInitial extends MainDashState {}

class MainDashLoading extends MainDashState {}

class MainDashSuccess extends MainDashState {
  final StatisticsModel model;

  MainDashSuccess({required this.model});
}

class MainDashError extends MainDashState {}
