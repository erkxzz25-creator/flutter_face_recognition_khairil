import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:permission_handler/permission_handler.dart';

class CameraPage extends StatefulWidget {
  final bool isRecognition;

  const CameraPage({super.key, this.isRecognition = false});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  CameraController? controller;

  List<CameraDescription> cameras = [];

  int cameraIndex = 0;

  List<Face> faces = [];

  final faceDetector = FaceDetector(
    options: FaceDetectorOptions(enableContours: true, enableLandmarks: true),
  );

  bool isDetecting = false;

  @override
  void initState() {
    super.initState();
    initCamera();
  }

  Future<void> initCamera() async {
    try {
      var status = await Permission.camera.request();

      if (!status.isGranted) {
        print("Izin kamera ditolak");
        return;
      }

      cameras = await availableCameras();

      if (cameras.isEmpty) {
        print("Tidak ada kamera");
        return;
      }

      controller = CameraController(
        cameras[cameraIndex],
        ResolutionPreset.medium,
        enableAudio: false,
      );

      await controller!.initialize();

      startStream();

      if (mounted) {
        setState(() {});
      }
    } catch (e) {
      print("Error camera: $e");
    }
  }

  Future<void> startStream() async {
    await controller!.startImageStream((CameraImage image) async {
      if (!isDetecting) {
        isDetecting = true;

        await processCameraImage(image);

        await Future.delayed(const Duration(milliseconds: 300));

        isDetecting = false;
      }
    });
  }

  Future<void> switchCamera() async {
    cameraIndex = (cameraIndex + 1) % cameras.length;

    await controller?.dispose();

    controller = CameraController(
      cameras[cameraIndex],
      ResolutionPreset.medium,
      enableAudio: false,
    );

    await controller!.initialize();

    await startStream();

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> processCameraImage(CameraImage image) async {
    try {
      final WriteBuffer allBytes = WriteBuffer();

      for (Plane plane in image.planes) {
        allBytes.putUint8List(plane.bytes);
      }

      final bytes = allBytes.done().buffer.asUint8List();

      final inputImage = InputImage.fromBytes(
        bytes: bytes,

        metadata: InputImageMetadata(
          size: Size(image.width.toDouble(), image.height.toDouble()),

          rotation: InputImageRotation.rotation90deg,

          format: InputImageFormat.yuv420,

          bytesPerRow: image.planes.first.bytesPerRow,
        ),
      );

      final detectedFaces = await faceDetector.processImage(inputImage);

      if (mounted) {
        setState(() {
          faces = detectedFaces;
        });
      }
    } catch (e) {
      print("Error detect: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    if (controller == null || !controller!.value.isInitialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final size = MediaQuery.of(context).size;

    final previewSize = controller!.value.previewSize!;

    final scaleX = size.width / previewSize.height;

    final scaleY = (size.height - 120) / previewSize.width;

    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0288D1),

        elevation: 0,

        title: Text(
          widget.isRecognition ? "Face Recognition" : "Dataset Scanner",

          style: const TextStyle(
            fontWeight: FontWeight.bold,

            color: Colors.white,
          ),
        ),

        actions: [
          IconButton(
            onPressed: switchCamera,

            icon: const Icon(Icons.flip_camera_android, color: Colors.white),
          ),
        ],
      ),

      body: Stack(
        children: [
          CameraPreview(controller!),

          ...faces.map((face) {
            double left = face.boundingBox.left * scaleX;

            double top = face.boundingBox.top * scaleY;

            double width = face.boundingBox.width * scaleX;

            double height = face.boundingBox.height * scaleY;

            // 🔥 mirror fix kamera depan
            if (cameras[cameraIndex].lensDirection ==
                CameraLensDirection.front) {
              left = size.width - left - width;
            }

            return Positioned(
              left: left,

              top: top,

              width: width,

              height: height,

              child: Stack(
                children: [
                  // 🔥 MODERN BOUNDING BOX
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),

                      border: Border.all(
                        color: const Color(0xFF00E5FF),

                        width: 3,
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF00E5FF).withOpacity(0.7),

                          blurRadius: 20,

                          spreadRadius: 3,
                        ),
                      ],
                    ),
                  ),

                  // 🔥 NAMA FACE RECOGNITION
                  if (widget.isRecognition)
                    Positioned(
                      top: 0,

                      left: 0,

                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),

                        decoration: BoxDecoration(
                          color: const Color(0xFF00E5FF),

                          borderRadius: BorderRadius.circular(12),
                        ),

                        child: const Text(
                          "Khairil",

                          style: TextStyle(
                            color: Colors.black,

                            fontWeight: FontWeight.bold,

                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          }).toList(),
        ],
      ),

      // 🔥 TOMBOL DATASET
      floatingActionButton: widget.isRecognition
          ? null
          : FloatingActionButton(
              backgroundColor: const Color(0xFF00E5FF),

              elevation: 15,

              onPressed: () async {
                if (faces.isNotEmpty) {
                  TextEditingController nameController =
                      TextEditingController();

                  final name = await showDialog<String>(
                    context: context,

                    builder: (context) {
                      return AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),

                        title: const Text("Masukkan Nama"),

                        content: TextField(
                          controller: nameController,

                          decoration: InputDecoration(
                            hintText: "Nama orang",

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),

                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },

                            child: const Text("Batal"),
                          ),

                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context, nameController.text);
                            },

                            child: const Text("Simpan"),
                          ),
                        ],
                      );
                    },
                  );

                  if (name != null && name.isNotEmpty) {
                    Navigator.pop(context, name);
                  }
                } else {
                  print("Tidak ada wajah");
                }
              },

              child: const Icon(Icons.camera_alt, color: Colors.black),
            ),
    );
  }

  @override
  void dispose() {
    controller?.dispose();

    faceDetector.close();

    super.dispose();
  }
}
