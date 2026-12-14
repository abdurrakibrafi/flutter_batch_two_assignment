import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../constant/app_colors.dart';
import '../../utils/cutom_text_filed.dart';
import '../../utils/primary_button.dart';
import 'qr_scanner_view.dart';

/// QR Code Generator -- ek page e sob kichu
/// Step 1: user text / link likhbe
/// Step 2: "Generate QR" button chaple QR code toiri hobe
/// Step 3: QR er color change kora jabe
class QrGeneratorView extends StatefulWidget {
  const QrGeneratorView({super.key});

  @override
  State<QrGeneratorView> createState() => _QrGeneratorViewState();
}

class _QrGeneratorViewState extends State<QrGeneratorView> {
  /// text field theke data nite controller
  final TextEditingController textController = TextEditingController();

  /// je text diye QR banano hobe (empty thakle QR dekhabe na)
  String qrData = '';

  /// QR er selected color
  Color qrColor = Colors.black;

  /// user je color gula select korte parbe
  final List<Color> colors = [
    Colors.black,
    AppColors.primary,
    Colors.blue,
    Colors.red,
    Colors.purple,
  ];

  /// button chaple QR generate hobe
  void generateQr() {
    final text = textController.text.trim();

    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter some text or a link')),
      );
      return;
    }

    /// keyboard bondho kori
    FocusScope.of(context).unfocus();

    /// setState dile UI abar build hobe notun QR diye
    setState(() {
      qrData = text;
    });
  }

  /// sob kichu clear kori
  void clearQr() {
    textController.clear();
    setState(() {
      qrData = '';
    });
  }

  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('QR Code Generator'),
        centerTitle: true,
        backgroundColor: AppColors.background,
        elevation: 0,
        actions: [
          /// scanner page e jawar button
          IconButton(
            icon: const Icon(Icons.qr_code_scanner),
            onPressed: () => Get.to(() => const QrScannerView()),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            /// ---------- QR Preview Box ----------
            Container(
              width: double.infinity,
              height: 260,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.lightGreen,
                borderRadius: BorderRadius.circular(16),
              ),
              child: qrData.isEmpty
                  ? const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.qr_code_2, size: 80, color: Colors.grey),
                        SizedBox(height: 8),
                        Text(
                          'Your QR code will appear here',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      ],
                    )
                  : Container(
                      padding: const EdgeInsets.all(12),
                      color: Colors.white,
                      /// qr_flutter package er main widget
                      child: QrImageView(
                        data: qrData,
                        version: QrVersions.auto,
                        size: 200,
                        eyeStyle: QrEyeStyle(
                          eyeShape: QrEyeShape.circle,
                          color: qrColor,
                        ),
                        dataModuleStyle: QrDataModuleStyle(
                          dataModuleShape: QrDataModuleShape.square,
                          color: qrColor,
                        ),
                      ),
                    ),
            ),
            const SizedBox(height: 24),

            /// ---------- Input Field ----------
            CustomTextField(
              label: 'Text or Link',
              hint: 'e.g. https://flutter.dev',
              controller: textController,
              maxLines: 3,
            ),
            const SizedBox(height: 20),

            /// ---------- Color Picker ----------
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'QR Color',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: colors.map((color) {
                final isSelected = color == qrColor;
                return GestureDetector(
                  onTap: () => setState(() => qrColor = color),
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? AppColors.textPrimary : Colors.transparent,
                        width: 3,
                      ),
                    ),
                    child: isSelected
                        ? const Icon(Icons.check, color: Colors.white, size: 18)
                        : null,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 30),

            /// ---------- Buttons ----------
            PrimaryButton(title: 'Generate QR', onPressed: generateQr),
            const SizedBox(height: 12),
            TextButton(
              onPressed: clearQr,
              child: const Text(
                'Clear',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
