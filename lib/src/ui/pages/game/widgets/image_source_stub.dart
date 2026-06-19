import 'package:flutter/material.dart';

Widget buildImageFromLocalPathImpl(
  String path, {
  BoxFit fit = BoxFit.cover,
  double? width,
  double? height,
}) {
  return const Center(
    child: Icon(Icons.image_not_supported, color: Colors.white54, size: 28),
  );
}
