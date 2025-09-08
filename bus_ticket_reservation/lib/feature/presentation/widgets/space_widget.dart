import 'package:flutter/material.dart';


class SpaceWidget extends StatelessWidget {
  final double size;
  const SpaceWidget({super.key, required this.size});


  @override
  Widget build(BuildContext context) {
    return SizedBox(width: size, height: size);
  }
}