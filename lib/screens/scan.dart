import 'dart:typed_data';
import 'package:flutter/foundation.dart';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:typed_data';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  CameraController? controller;
  late PoseDetector poseDetector;
  bool isDetecting = false;
  bool poseVisible = false;

  @override
  void initState() {
    super.initState();
    poseDetector = PoseDetector(options: PoseDetectorOptions());
    initCamera();
  }

  Future<void> initCamera() async {
    await Permission.camera.request();
    final cameras = await availableCameras();

    controller = CameraController(
      cameras[0],
      ResolutionPreset.medium,
      enableAudio: false,
    );

    await controller!.initialize();
    startPoseStream();
    setState(() {});
  }

  // 🔥 Live camera image processing
  void startPoseStream() {
    controller!.startImageStream((image) async {
      if (isDetecting) return;
      isDetecting = true;

      final WriteBuffer allBytes = WriteBuffer();
      for (Plane plane in image.planes) {
        allBytes.putUint8List(plane.bytes);
      }

      final bytes = allBytes.done().buffer.asUint8List();

      final poseImage = InputImage.fromBytes(
        bytes: bytes,
        metadata: InputImageMetadata(
          size: Size(image.width.toDouble(), image.height.toDouble()),
          rotation: InputImageRotation.rotation90deg,
          format: InputImageFormat.nv21,
          bytesPerRow: image.planes[0].bytesPerRow,
        ),
      );

      final poses = await poseDetector.processImage(poseImage);

      setState(() => poseVisible = poses.isNotEmpty);
      isDetecting = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("AI Body Scan")),
      body: Stack(
        alignment: Alignment.center,
        children: [
          controller == null || !controller!.value.isInitialized
              ? const Center(child: CircularProgressIndicator())
              : CameraPreview(controller!),

          if (poseVisible)
            Positioned(
              bottom: 30,
              child: Container(
                padding: const EdgeInsets.all(14),
                color: Colors.white70,
                child: const Text(
                  "POSE DETECTED ✔",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            )
        ],
      ),
    );
  }
}
