import 'package:equatable/equatable.dart';

enum CellType { seat, space, door, driver, empty }


class Cell extends Equatable {
  final CellType type;
  final String? name; // only for seat
  const Cell({required this.type, this.name});


  @override
  List<Object?> get props => [type, name];
}

