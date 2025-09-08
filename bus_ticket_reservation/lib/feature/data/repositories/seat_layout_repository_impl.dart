

import 'package:bus_ticket_reservation/feature/data/data_source/remote/seat_layout_remote.dart';
import 'package:bus_ticket_reservation/feature/data/models/cell_model.dart';
import 'package:bus_ticket_reservation/feature/domain/entities/cell.dart';
import 'package:bus_ticket_reservation/feature/domain/repositories/seat_layout_repository.dart';

class SeatLayoutRepositoryImpl implements SeatLayoutRepository {
  final SeatLayoutRemoteDataSource remote;
  SeatLayoutRepositoryImpl(this.remote);


  @override
  Future<({List<List<Cell?>> grid, int maxColumns})> fetchLayout(String url) async {
    final rows = await remote.fetchRaw(url);


// First pass: compute max columns across rows (array rows vs map rows)
    int maxCols = 0;
    final normalized = <List<Cell?>>[];


    for (final row in rows) {
      if (row is List) {
        maxCols = row.length > maxCols ? row.length : maxCols;
      } else if (row is Map) {
// keys may be sparse (e.g., 0,1,3,4)
        final numericKeys = row.keys
            .map((k) => int.tryParse(k.toString()))
            .whereType<int>()
            .toList();
        if (numericKeys.isEmpty) {
          maxCols = maxCols > 0 ? maxCols : 0; // stays
        } else {
          final rowCols = (numericKeys.reduce((a, b) => a > b ? a : b)) + 1;
          if (rowCols > maxCols) maxCols = rowCols;
        }
      } else {
// Unknown row type → treat as empty row
      }
    }


// Second pass: normalize each row to length maxCols
    for (final row in rows) {
      if (row is List) {
        final cells = row
            .map<Cell?>((e) => e is Map<String, dynamic>
            ? CellModel.fromJson(e)
            : const Cell(type: CellType.empty))
            .toList();
        while (cells.length < maxCols) {
          cells.add(const Cell(type: CellType.empty));
        }
        normalized.add(cells);
      } else if (row is Map) {
        final cells = List<Cell?>.filled(maxCols, const Cell(type: CellType.empty), growable: false);
        row.forEach((key, value) {
          final idx = int.tryParse(key.toString());
          if (idx != null && idx >= 0 && idx < maxCols) {
            if (value is Map<String, dynamic>) {
              cells[idx] = CellModel.fromJson(value);
            } else {
              cells[idx] = const Cell(type: CellType.empty);
            }
          }
        });
        normalized.add(cells);
      } else {
        normalized.add(List<Cell?>.filled(maxCols, const Cell(type: CellType.empty), growable: false));
      }
    }


    return (grid: normalized, maxColumns: maxCols);
  }
}