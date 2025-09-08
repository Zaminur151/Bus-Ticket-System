import 'package:flutter/material.dart';


class SeatWidget extends StatelessWidget {
  final String label;
  final double size;
  const SeatWidget({super.key, required this.label, required this.size});


  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue),
      ),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }
}