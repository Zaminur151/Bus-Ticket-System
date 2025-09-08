import 'package:flutter/material.dart';


class DoorWidget extends StatelessWidget {
  final double size;
  const DoorWidget({super.key, required this.size});


  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey),
      ),
      child: const Icon(Icons.door_front_door_outlined),
    );
  }
}