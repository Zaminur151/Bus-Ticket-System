

import 'package:bus_ticket_reservation/feature/domain/entities/cell.dart';
import 'package:bus_ticket_reservation/feature/presentation/bloc/seat_layout_bloc.dart';
import 'package:bus_ticket_reservation/feature/presentation/bloc/seat_layout_event.dart';
import 'package:bus_ticket_reservation/feature/presentation/bloc/seat_layout_state.dart';
import 'package:bus_ticket_reservation/feature/presentation/widgets/door_widget.dart';
import 'package:bus_ticket_reservation/feature/presentation/widgets/driver_widget.dart';
import 'package:bus_ticket_reservation/feature/presentation/widgets/empty_cell_widget.dart';
import 'package:bus_ticket_reservation/feature/presentation/widgets/seat_widget.dart';
import 'package:bus_ticket_reservation/feature/presentation/widgets/space_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: const Text('Bus Seat Layout'),
        actions: [
          BlocBuilder<SeatLayoutBloc, SeatLayoutState>(
            builder: (context, state) {
              final isApi1 = switch (state) {
                SeatLayoutLoaded s => s.source == ApiSource.api1,
                SeatLayoutLoading s => s.source == ApiSource.api1,
                SeatLayoutError s => s.source == ApiSource.api1,
                _ => true,
              };
              return Row(children: [
                const Text('API 1'),
                Switch(
                  value: !isApi1,
                  onChanged: (_) => context.read<SeatLayoutBloc>().add(const ToggleApi()),
                ),
                const Text('API 2'),
              ]);
            },
          )
        ],
      ),
      body: SafeArea(
        child: BlocBuilder<SeatLayoutBloc, SeatLayoutState>(
          builder: (context, state) {
            if (state is SeatLayoutInitial) {
              // Trigger API load
              context.read<SeatLayoutBloc>().add(const LoadSeatLayout(ApiSource.api1));
              return const Center(child: CircularProgressIndicator());
            }

            if (state is SeatLayoutLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is SeatLayoutError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Error: ${state.message}'),
                    ElevatedButton(
                      onPressed: () => context.read<SeatLayoutBloc>().add(const RetryLoad()),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            if (state is SeatLayoutLoaded) {
              return LayoutBuilder(
                builder: (context, constraints) {
                  final padding = 16.0;
                  final gap = 8.0;
                  final maxCols = state.maxColumns;
                  final availableWidth =
                      constraints.maxWidth - padding * 2 - gap * (maxCols - 1);
                  final size = (availableWidth / maxCols).clamp(36.0, 72.0);

                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        for (final row in state.grid)
                          Padding(
                            padding: EdgeInsets.only(bottom: gap),
                            child: Row(
                              children: [
                                for (int c = 0; c < row.length; c++) ...[
                                  _buildCell(row[c], size),
                                  if (c != row.length - 1) SizedBox(width: gap),
                                ]
                              ],
                            ),
                          ),
                      ],
                    ),
                  );
                },
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

Widget _buildCell(Cell? cell, double size) {
  if (cell == null) return EmptyCellWidget(size: size);
  switch (cell.type) {
    case CellType.seat:
      return SeatWidget(label: cell.name ?? '', size: size);
    case CellType.space:
      return SpaceWidget(size: size);
    case CellType.door:
      return DoorWidget(size: size);
    case CellType.driver:
      return DriverWidget(size: size);
    case CellType.empty:
      return EmptyCellWidget(size: size);
  }
}

}
