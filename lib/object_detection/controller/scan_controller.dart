import 'dart:io';
// Import for Uint8List
import 'package:camera/camera.dart';
import 'package:get/get.dart';
import 'package:google_mlkit_object_detection/google_mlkit_object_detection.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/services.dart';

class ScanController extends GetxController {
  late CameraController cameraController;
  late ObjectDetector objectDetector;
  late List<CameraDescription> cameras;

  var isCameraReady = false.obs;
  var isCameraInitialized = false.obs;
  var detectedObjects = <DetectedObject>[].obs; // To store detected objects

  final _isDetecting = false.obs; // Custom flag for processing state

  final _orientations = {
    DeviceOrientation.portraitUp: 0,
    DeviceOrientation.landscapeLeft: 90,
    DeviceOrientation.portraitDown: 180,
    DeviceOrientation.landscapeRight: 270,
  };

  @override
  void onInit() {
    super.onInit();
    initCamera();// Initialize camera hardware
    initObjectDetector();// Initialize ML Kit object detector
  }

  @override
  void dispose() {
    if (isCameraInitialized.value) {
      cameraController.dispose();
    }
    objectDetector.close();
    super.dispose();
  }

  void initObjectDetector() {
    final options = ObjectDetectorOptions(
      mode: DetectionMode.stream,
      classifyObjects: true,
      multipleObjects: true,
    );
    objectDetector = ObjectDetector(options: options);
    print("Object Detector Initialized");
  }

  Future<void> initCamera() async {
    cameras = await availableCameras();
    if (cameras.isEmpty) {
      print("No cameras available.");
      return;
    }

    if (await Permission.camera.request().isGranted) {
      cameraController = CameraController(
        cameras[0],
        ResolutionPreset.low,
        enableAudio: false,
        imageFormatGroup:
            Platform.isAndroid
                ? ImageFormatGroup
                    .nv21 // Ensure NV21 is requested
                : ImageFormatGroup.bgra8888,
      );

      try {
        await cameraController.initialize();
        await Future.delayed(const Duration(milliseconds: 200));
        isCameraReady.value = true;
        isCameraInitialized.value = true;
        update();

        print("Camera Initialized: ${cameraController.value.isInitialized}");
        print("Camera Ready: ${isCameraReady.value}");

        await cameraController
            .startImageStream((CameraImage image) async {
              if (_isDetecting.value) {
                return;
              }
              _isDetecting.value = true;

              try {
                final inputImage = _inputImageFromCameraImage(image);
                if (inputImage != null) {
                  try {
                    final objects = await objectDetector.processImage(
                      inputImage,
                    );
                    detectedObjects.value = objects;
                  } catch (e) {
                    print("ML Kit processing error: $e");
                  }
                }
              } catch (e) {
                print("Image processing error: $e");
              } finally {
                _isDetecting.value = false;
              }
            })
            .catchError((error) {
              print("Error in image stream: $error");
              _isDetecting.value = false;
            });
      } catch (e) {
        isCameraReady.value = false;
        isCameraInitialized.value = false;
        print("Error initializing camera: $e");
        if (e is CameraException) {
          print(
            "Camera Exception Code: ${e.code}, Description: ${e.description}",
          );
        }
        _isDetecting.value = false;
      }
    } else {
      print("Camera permission denied.");
    }
  }

  InputImage? _inputImageFromCameraImage(CameraImage image) {
    try {
      final camera = cameras[0];
      final sensorOrientation = camera.sensorOrientation;
      InputImageRotation? rotation;

      if (Platform.isIOS) {
        rotation = InputImageRotationValue.fromRawValue(sensorOrientation);
        if (rotation == null) {
          print("Invalid rotation value for iOS: $sensorOrientation");
          return null;
        }
      } else {
        // Android
        final deviceOrientation = cameraController.value.deviceOrientation;
        final rotationComp = _orientations[deviceOrientation];
        if (rotationComp == null) {
          print(
            "Could not determine rotation for device orientation: $deviceOrientation",
          );
          return null;
        }

        int rotationCompensation = sensorOrientation;
        if (camera.lensDirection == CameraLensDirection.front) {
          // For front camera on Android, adjust for mirroring
          rotationCompensation = (sensorOrientation + rotationComp) % 360;
        } else {
          // For back camera on Android
          rotationCompensation = (sensorOrientation - rotationComp + 360) % 360;
        }
        rotation = InputImageRotationValue.fromRawValue(rotationCompensation);
        if (rotation == null) {
          print("Invalid rotation value for Android: $rotationCompensation");
          return null;
        }
      }

      InputImageFormat? imageFormat;
      if (Platform.isAndroid) {
        switch (image.format.raw) {
          case 35: // YUV_420_888
            imageFormat = InputImageFormat.nv21;
            break;
          case 17: // NV21
            imageFormat = InputImageFormat.nv21;
            break;
          default:
            print(
              'Unsupported Android image format raw value: ${image.format.raw}',
            );
            return null;
        }
      } else if (Platform.isIOS) {
        switch (image.format.raw) {
          case 875704438: // BGRA8888
            imageFormat = InputImageFormat.bgra8888;
            break;
          default:
            print(
              'Unsupported iOS image format raw value: ${image.format.raw}',
            );
            return null;
        }
      }

      if (imageFormat == null) {
        print(
          'Failed to determine InputImageFormat for platform: ${Platform.operatingSystem}',
        );
        return null;
      }

      if (Platform.isAndroid && imageFormat == InputImageFormat.nv21) {
        // --- START OF CRUCIAL ANDROID FIX ---
        // Convert YUV_420_888 to NV21 byte buffer
        final allBytes = WriteBuffer();
        for (final plane in image.planes) {
          allBytes.putUint8List(plane.bytes);
        }
        final bytes = allBytes.done().buffer.asUint8List();

        return InputImage.fromBytes(
          bytes: bytes,
          metadata: InputImageMetadata(
            size: Size(image.width.toDouble(), image.height.toDouble()),
            rotation: rotation,
            format: imageFormat,
            // For NV21, bytesPerRow is typically the image width for the Y plane
            // and often half the width for U and V planes, but the total bytesPerRow
            // for the combined buffer would be the width for the Y component.
            // When converting to a single NV21 buffer, the bytesPerRow corresponds
            // to the full image width for the Y component.
            bytesPerRow: image.planes[0].bytesPerRow,
          ),
        );
        // --- END OF CRUCIAL ANDROID FIX ---
      } else if (Platform.isIOS && imageFormat == InputImageFormat.bgra8888) {
        if (image.planes.length != 1 || image.planes[0].bytes.isEmpty) {
          print(
            "BGRA8888 image planes issue. Expected 1 plane, got ${image.planes.length}",
          );
          return null;
        }
        final plane = image.planes.first;
        return InputImage.fromBytes(
          bytes: plane.bytes,
          metadata: InputImageMetadata(
            size: Size(image.width.toDouble(), image.height.toDouble()),
            rotation: rotation,
            format: imageFormat,
            bytesPerRow: plane.bytesPerRow,
          ),
        );
      } else {
        print(
          "Unsupported image format or platform combination: $imageFormat on ${Platform.operatingSystem}",
        );
        return null;
      }
    } catch (e) {
      print("Error converting CameraImage to InputImage: $e");
      return null;
    }
  }
}
