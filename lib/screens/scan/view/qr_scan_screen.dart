import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import 'package:qr_scanner_overlay/qr_scanner_overlay.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/screens/scan/providers/scan_provider.dart';
import 'package:tourist/widgets/buttons/default_button.dart';

class QRScanScreen extends StatefulWidget {
  static const routeName = "/scan";

  const QRScanScreen({super.key});

  @override
  State<StatefulWidget> createState() => _QRScanScreenState();
}

class _QRScanScreenState extends State<QRScanScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<ScanProvider>().isScanning = true;
      context.read<ScanProvider>().qrController = MobileScannerController(
        detectionSpeed: DetectionSpeed.normal,
        formats: [BarcodeFormat.qrCode],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();
    final provider = context.watch<ScanProvider>();
    final size = MediaQuery.of(context).size;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        title: Text(
          'Scan Shop QR Code',
          style: themeModel.theme.appBarTheme.titleTextStyle,
        ),
        centerTitle: true,
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          if (provider.isScanning)
            MobileScanner(
              controller: provider.qrController,
              onDetect: (barcodes) async {
                await provider.handleQrDetection(barcodes, context);
              },
            ),
          QRScannerOverlay(
            overlayColor: const Color(0xFF333546),
            borderColor: Colors.white,
            borderRadius: 20,
            scanAreaHeight: 260,
            scanAreaWidth: 260,
          ),
          Positioned(
            bottom: size.height / 10 + 100,
            child: Text(
              'Position QR code inside the frame to scan',
              style: themeModel.theme.appBarTheme.titleTextStyle,
            ),
          ),
          if (!provider.isScanning || provider.isLoading)
            Positioned(
              bottom: size.height / 10,
              child: DefaultButton(
                width: size.width / 2,
                onPressed: provider.isLoading
                    ? null
                    : () async {
                        provider.isScanning = true;
                        provider.qrController = MobileScannerController(
                          detectionSpeed: DetectionSpeed.normal,
                          formats: [BarcodeFormat.qrCode],
                        );
                      },
                child: provider.isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                        'Scan Now',
                        style: themeModel.theme.textTheme.displaySmall!
                            .copyWith(color: Colors.white),
                      ),
              ),
            ),
        ],
      ),
    );
  }
}
