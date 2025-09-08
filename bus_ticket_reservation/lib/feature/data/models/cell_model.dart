
import 'package:bus_ticket_reservation/feature/domain/entities/cell.dart';

class CellModel extends Cell {
  const CellModel({required super.type, super.name});


  factory CellModel.fromJson(Map<String, dynamic> json) {
    final typeStr = (json['type'] as String?)?.toLowerCase();
    switch (typeStr) {
      case 'seat':
        return CellModel(type: CellType.seat, name: json['name']?.toString());
      case 'space':
        return const CellModel(type: CellType.space);
      case 'door':
        return const CellModel(type: CellType.door);
      case 'driver':
        return const CellModel(type: CellType.driver);
      default:
        return const CellModel(type: CellType.empty);
    }
  }
}