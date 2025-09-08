import 'package:equatable/equatable.dart';

enum ApiSource { api1, api2 }


abstract class SeatLayoutEvent extends Equatable {
  const SeatLayoutEvent();
  @override
  List<Object?> get props => [];
}


class LoadSeatLayout extends SeatLayoutEvent {
  final ApiSource source;
  const LoadSeatLayout(this.source);
}


class ToggleApi extends SeatLayoutEvent {
  const ToggleApi();
}


class RetryLoad extends SeatLayoutEvent {
  const RetryLoad();
}