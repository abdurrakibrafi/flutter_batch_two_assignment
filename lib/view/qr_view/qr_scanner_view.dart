import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../constant/app_colors.dart';

/// QR Code Scanner -- ek page e sob kichu
/// Step 1: camera open hobe
/// Step 2: QR code er dike camera dhorle automatic scan hobe
/// Step 3: result niche dekhabe, copy kora jabe, abar scan kora jabe
class QrScannerView extends StatefulWidget {
  const QrScannerView({super.key});

  @override
  State<QrScannerView> createState() => _QrScannerViewState();
}

class _QrScannerViewState extends State<QrScannerView> {
  /// camera control korar jonno controller (flash, camera switch, start/stop)
  final MobileScannerController scannerController = MobileScannerController();

  /// scan kore je text pawa gelo (null mane ekhono kichu scan hoy nai)
  String? scannedText;

  /// QR detect hole ei function call hobe
  void onDetect(BarcodeCapture capture) {
    /// already ekta result thakle notun kore scan korbo na
    if (scannedText != null) return;

    final String? value = capture.barcodes.first.rawValue;
    if (value == null) return;

    /// phone ektu vibrate korbe -- user bujhbe scan hoyeche
    HapticFeedback.mediumImpact();

    /// result paoar por camera bondho kori
    scannerController.stop();

    setState(() {
      scannedText = value;
    });
  }

  /// abar scan korar jonno
  void scanAgain() {
    setState(() {
      scannedText = null;
    });
    scannerController.start();
  }

  /// result clipboard e copy kori
  void copyResult() {
    Clipboard.setData(ClipboardData(text: scannedText!));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Copied to clipboard')),
    );
  }

  @override
  void dispose() {
    /// page theke ber hole camera off kora must
    scannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('QR Code Scanner'),
        centerTitle: true,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        actions: [
          /// flash on/off
          IconButton(
            icon: const Icon(Icons.flash_on),
            onPressed: () => scannerController.toggleTorch(),
          ),
          /// front/back camera switch
          IconButton(
            icon: const Icon(Icons.cameraswitch),
            onPressed: () => scannerController.switchCamera(),
          ),
        ],
      ),
      body: Column(
        children: [
          /// ---------- Camera Area ----------
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                /// mobile_scanner package er main widget -- camera preview
                MobileScanner(
                  controller: scannerController,
                  onDetect: onDetect,
                  /// camera permission na dile / error hole eta dekhabe
                  errorBuilder: (context, error) {
                    return const Center(
                      child: Text(
                        'Camera not available.\nPlease allow camera permission.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white),
                      ),
                    );
                  },
                ),

                /// majhkhane ekta square frame -- user bujhbe kothay QR rakhte hobe
                Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primary, width: 4),
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ],
            ),
          ),

          /// ---------- Result Area ----------
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: scannedText == null
                ? const Text(
                    'Point the camera at a QR code',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textSecondary),
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Scan Result',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      SelectableText(
                        scannedText!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: AppColors.textPrimary),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: copyResult,
                              icon: const Icon(Icons.copy),
                              label: const Text('Copy'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: scanAgain,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: Colors.white,
                              ),
                              icon: const Icon(Icons.qr_code_scanner),
                              label: const Text('Scan Again'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
