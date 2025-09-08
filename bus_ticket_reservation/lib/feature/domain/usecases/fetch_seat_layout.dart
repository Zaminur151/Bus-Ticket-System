import 'package:bus_ticket_reservation/feature/domain/entities/cell.dart';
import 'package:bus_ticket_reservation/feature/domain/repositories/seat_layout_repository.dart';

class FetchSeatLayout {
  final SeatLayoutRepository repo;
  FetchSeatLayout(this.repo);
  Future<({List<List<Cell?>> grid, int maxColumns})> call(String url) => repo.fetchLayout(url);
}