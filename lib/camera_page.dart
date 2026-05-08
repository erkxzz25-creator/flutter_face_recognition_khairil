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

    final scaleY = size.height / previewSize.width;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isRecognition ? "Face Recognition" : "Dataset Wajah",
        ),

        actions: [
          IconButton(
            onPressed: switchCamera,

            icon: const Icon(Icons.flip_camera_android),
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

            // 🔥 mirror fix hanya kamera depan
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
                  // 🔥 bounding box
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.red, width: 2),
                    ),
                  ),

                  // 🔥 nama recognition
                  if (widget.isRecognition)
                    Positioned(
                      top: 0,

                      left: 0,

                      child: Container(
                        color: Colors.red,

                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),

                        child: const Text(
                          "Khairil",

                          style: TextStyle(
                            color: Colors.white,

                            fontSize: 14,

                            fontWeight: FontWeight.bold,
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

      // 🔥 tombol dataset
      floatingActionButton: widget.isRecognition
          ? null
          : FloatingActionButton(
              onPressed: () async {
                if (faces.isNotEmpty) {
                  TextEditingController nameController =
                      TextEditingController();

                  final name = await showDialog<String>(
                    context: context,

                    builder: (context) {
                      return AlertDialog(
                        title: const Text("Masukkan Nama"),

                        content: TextField(
                          controller: nameController,

                          decoration: const InputDecoration(
                            hintText: "Nama orang",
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

              child: const Icon(Icons.camera),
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
