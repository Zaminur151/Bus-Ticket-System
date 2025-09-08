import 'package:flutter/material.dart';


class DriverWidget extends StatelessWidget {
  final double size;
  const DriverWidget({super.key, required this.size});


  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.amber.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.orange),
      ),
      child: const Icon(Icons.drive_eta_outlined),
    );
  }
}