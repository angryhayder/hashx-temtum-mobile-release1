import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/screens/kyc/views/id_overlay_shape.dart';
import 'package:tourist/widgets/buttons/default_button.dart';

class DocumentScanScreen extends StatefulWidget {
  static const routeName = "/document-scan";
  const DocumentScanScreen({super.key});

  @override
  State<DocumentScanScreen> createState() => _DocumentScanScreenState();
}

class _DocumentScanScreenState extends State<DocumentScanScreen> {
  CameraController? controller;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      final camera = (await availableCameras()).firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.back,
      );

      controller = CameraController(camera, ResolutionPreset.max);
      controller
          ?.initialize()
          .then((_) {
            if (!mounted) {
              return;
            }
            setState(() {});
          })
          .catchError((Object e) {
            Navigator.pop(context);
          });
    });
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  Future<void> takePhoto() async {
    final themeModel = context.read<ThemeModel>();

    final image = await controller!.takePicture();

    final croppedFile = await ImageCropper().cropImage(
      sourcePath: image.path,
      // aspectRatioPresets: [
      //   CropAspectRatioPreset.square,
      //   CropAspectRatioPreset.ratio3x2,
      //   CropAspectRatioPreset.original,
      //   CropAspectRatioPreset.ratio4x3,
      //   CropAspectRatioPreset.ratio16x9
      // ],
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle:
              'Please crop the image so that it only contains the scanned document.',
          toolbarColor: themeModel.accentColor,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: false,
        ),
        IOSUiSettings(
          title:
              'Please crop the image so that it only contains the scanned document.',
        ),
      ],
    );

    if (croppedFile != null && mounted) Navigator.pop(context, croppedFile);
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();

    final width = MediaQuery.of(context).size.width;
    return Stack(
      children: [
        Positioned.fill(
          child: Builder(
            builder: (context) {
              if (!(controller?.value.isInitialized ?? false)) {
                return Container();
              }
              return CameraPreview(controller!);
            },
          ),
        ),
        Positioned.fill(
          child: Container(
            decoration: ShapeDecoration(
              shape: DocumentOverlayShape(
                cutOutWidth: width - 40,
                cutOutHeight: (width - 40) / 1.4,
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 40,
          left: 20,
          right: 20,
          child: Column(
            children: [
              Text(
                "Position your document inside the frame. Make sure that all the models is clearly visible.",
                style: themeModel.theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              DefaultButton(
                onPressed: takePhoto,
                height: 45,
                width: 200,
                child: const Text("Scan Now"),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
