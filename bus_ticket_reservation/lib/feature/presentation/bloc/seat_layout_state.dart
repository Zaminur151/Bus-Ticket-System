import 'package:bus_ticket_reservation/feature/domain/entities/cell.dart';
import 'package:bus_ticket_reservation/feature/presentation/bloc/seat_layout_event.dart';
import 'package:equatable/equatable.dart';

abstract class SeatLayoutState extends Equatable {
  const SeatLayoutState();
  @override
  List<Object?> get props => [];
}


class SeatLayoutInitial extends SeatLayoutState {}


class SeatLayoutLoading extends SeatLayoutState {
  final ApiSource source;
  const SeatLayoutLoading(this.source);
}


class SeatLayoutLoaded extends SeatLayoutState {
  final ApiSource source;
  final List<List<Cell?>> grid;
  final int maxColumns;
  const SeatLayoutLoaded({required this.source, required this.grid, required this.maxColumns});
}


class SeatLayoutError extends SeatLayoutState {
  final ApiSource source;
  final String message;
  const SeatLayoutError(this.source, this.message);
}