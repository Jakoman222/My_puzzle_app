import 'package:flutter/material.dart';
import 'image_source_stub.dart' if (dart.library.io) 'image_source_io.dart';

Widget buildImageFromLocalPath(
  String path, {
  BoxFit fit = BoxFit.cover,
  double? width,
  double? height,
}) {
  return buildImageFromLocalPathImpl(
    path,
    fit: fit,
    width: width,
    height: height,
  );
}
