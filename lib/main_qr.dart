import 'package:flutter/material.dart';
import 'package:flutter_batch_two_assignment/view/qr_view/qr_generator_view.dart';
import 'package:get/get.dart';

/// QR page directly run korar jonno: flutter run -t lib/main_qr.dart
void main() => runApp(
  const GetMaterialApp(debugShowCheckedModeBanner: false, home: QrGeneratorView()),
);
