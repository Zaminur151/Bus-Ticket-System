import 'package:flutter/material.dart';


class EmptyCellWidget extends StatelessWidget {
  final double size;
  const EmptyCellWidget({super.key, required this.size});


  @override
  Widget build(BuildContext context) => SizedBox(width: size, height: size);
}