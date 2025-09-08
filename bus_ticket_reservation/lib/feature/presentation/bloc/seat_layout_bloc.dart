

import 'package:bus_ticket_reservation/feature/domain/usecases/fetch_seat_layout.dart';
import 'package:bus_ticket_reservation/feature/presentation/bloc/seat_layout_event.dart';
import 'package:bus_ticket_reservation/feature/presentation/bloc/seat_layout_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SeatLayoutBloc extends Bloc<SeatLayoutEvent, SeatLayoutState> {
  final FetchSeatLayout fetch;
  ApiSource _current = ApiSource.api1;


  static const api1 = 'https://api.jsonbin.io/v3/b/68b7cce7d0ea881f407010d6';
  static const api2 = 'https://api.jsonbin.io/v3/b/68bd5016ae596e708fe58eb1';


  SeatLayoutBloc(this.fetch) : super(SeatLayoutInitial()) {
    on<LoadSeatLayout>(_onLoad);
    on<ToggleApi>(_onToggle);
    on<RetryLoad>(_onRetry);
  }


  String _urlFor(ApiSource s) => s == ApiSource.api1 ? api1 : api2;


  Future<void> _onLoad(LoadSeatLayout event, Emitter<SeatLayoutState> emit) async {
    _current = event.source;
    emit(SeatLayoutLoading(_current));
    try {
      final result = await fetch(_urlFor(_current));
      emit(SeatLayoutLoaded(source: _current, grid: result.grid, maxColumns: result.maxColumns));
    } catch (e) {
      emit(SeatLayoutError(_current, e.toString()));
    }
  }


  Future<void> _onToggle(ToggleApi event, Emitter<SeatLayoutState> emit) async {
    final next = _current == ApiSource.api1 ? ApiSource.api2 : ApiSource.api1;
    add(LoadSeatLayout(next));
  }


  Future<void> _onRetry(RetryLoad event, Emitter<SeatLayoutState> emit) async {
    add(LoadSeatLayout(_current));
  }
}