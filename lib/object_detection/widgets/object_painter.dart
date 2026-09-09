// lib/widgets/object_painter.dart
import 'package:flutter/material.dart';
import 'package:google_mlkit_object_detection/google_mlkit_object_detection.dart'; // Import DetectedObject

class ObjectPainter extends CustomPainter {
  final List<DetectedObject> detectedObjects;
  final Size imageSize; // The size of the image being processed (e.g., camera preview size)

  ObjectPainter({required this.detectedObjects, required this.imageSize});

  @override
  void paint(Canvas canvas, Size size) {
    // Calculate scaling factors based on the UI's available size and the image's original size
    final scaleX = size.width / imageSize.width;
    final scaleY = size.height / imageSize.height;

    for (var object in detectedObjects) {
      final rect = object.boundingBox;
      final paint = Paint()
        ..color = Colors.red
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0;

      // Scale the bounding box to fit the canvas size
      final scaledRect = Rect.fromLTRB(
        rect.left * scaleX,
        rect.top * scaleY,
        rect.right * scaleX,
        rect.bottom * scaleY,
      );

      canvas.drawRect(scaledRect, paint);

      // Draw labels
      for (var label in object.labels) {
        final textPainter = TextPainter(
          text: TextSpan(
            text: '${label.text} (${(label.confidence * 100).toStringAsFixed(0)}%)',
            style: const TextStyle( // Use const for TextStyle if values are constant
              color: Colors.white,
              fontSize: 12,
              backgroundColor: Colors.red,
            ),
          ),
          textDirection: TextDirection.ltr,
        );
        textPainter.layout();
        // Position the text above the bounding box
        textPainter.paint(canvas, Offset(scaledRect.left, scaledRect.top - textPainter.height - 5)); // Added -5 for a small margin
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // Only repaint if the detected objects list changes
    // This comparison will work for the List<DetectedObject> if its contents change
    // You might need a more robust comparison if the list itself is a new instance
    // but contains the same logical objects. For simple lists like this, it's often fine.
    return oldDelegate is ObjectPainter && detectedObjects != oldDelegate.detectedObjects;
  }
}