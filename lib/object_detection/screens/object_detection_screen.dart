// lib/screens/object_detection_screen.dart
// Make sure to import camera if CameraPreview is used
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suchithvam_app/object_detection/view/camera_view.dart';
import '../controller/scan_controller.dart'; // Adjust path if your controller is elsewhere
import '../widgets/object_painter.dart'; // Import your custom painter

class ObjectDetectionScreen extends StatelessWidget {
  final ScanController scanController = Get.put(ScanController());
  ObjectDetectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Object Detection')),
      body: Obx(() {
        if (!scanController.isCameraReady.value) {
          return const Center(child: CircularProgressIndicator());
        }

// Ensure cameraController and previewSize are initialized before using
        if (!scanController.isCameraInitialized.value ||
            scanController.cameraController.value.previewSize == null) {
          return const Center(
            child: Text(
              "Camera not yet initialized or preview size not available.",
            ),
          );
        }

        return Stack(
          children: [
            // 1. Camera Preview (shows the live feed)
            const Positioned.fill(
              child: CameraView(),
            ),

            // 2. Custom Painter (draws the detections)
            Positioned.fill(
              child: CustomPaint(
                painter: ObjectPainter(
                  detectedObjects: scanController.detectedObjects.value,
                  imageSize: scanController.cameraController.value.previewSize!,
                ),
                child: Container(),
              ),
            ),

            // 3. Display list of detected object names
            Positioned(
              top: 10, // Adjust position as needed
              left: 10, // Adjust position as needed
              right: 10, // Adjust position as needed
              child: Container(
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: Colors.black54, // Semi-transparent background
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Detected Objects:',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 5),
                    if (scanController.detectedObjects.value.isEmpty)
                      const Text(
                        'No objects detected yet.',
                        style: TextStyle(color: Colors.white70),
                      )
                    else
                      ...scanController.detectedObjects.value.map((object) {
                        final labels = object.labels;
                        if (labels.isNotEmpty) {
                          // Display all labels for the detected object
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: labels.map((label) {
                              return Text(
                                '${label.text} (${(label.confidence * 100).toStringAsFixed(0)}%)',
                                style: const TextStyle(color: Colors.white),
                              );
                            }).toList(),
                          );
                        }
                        return const SizedBox.shrink(); // If no labels
                      }),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
