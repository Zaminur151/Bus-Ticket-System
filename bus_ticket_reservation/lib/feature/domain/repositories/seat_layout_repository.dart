import 'package:bus_ticket_reservation/feature/domain/entities/cell.dart';

abstract class SeatLayoutRepository {
  /// Returns a normalized grid of rows, each row padded to [maxColumns].
  Future<({List<List<Cell?>> grid, int maxColumns})> fetchLayout(String url);
}