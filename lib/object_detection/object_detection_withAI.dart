import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Object Detection',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Roboto',
      ),
      home: const ObjectDetectionScreen(),
    );
  }
}

/// Model representing a single detected object's result data.
class DetectionResult {
  final int detectedObject;
  final int category;
  final String? trackingId;
  final String entityId;
  final Rect boundingBox; // (left, top) - (right, bottom)
  final double confidence; // 0.0 - 1.0
  final String categoryLabel;

  const DetectionResult({
    required this.detectedObject,
    required this.category,
    this.trackingId,
    required this.entityId,
    required this.boundingBox,
    required this.confidence,
    required this.categoryLabel,
  });
}

class ObjectDetectionScreen extends StatelessWidget {
  const ObjectDetectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample detection result — replace with real output from your
    // object-detection pipeline (e.g. Google ML Kit / TFLite).
    const result = DetectionResult(
      detectedObject: 0,
      category: 3,
      trackingId: null,
      entityId: '/m/02wbm',
      boundingBox: Rect.fromLTRB(201, 174, 847, 817),
      confidence: 0.94,
      categoryLabel: 'food',
    );

    // Replace with your actual image asset/file/network image.
    const imageProvider = AssetImage('assets/images/apple.jpg');

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Object Detection',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF6A1B9A),
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 24),
            // Image with bounding box overlay
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: AspectRatio(
                aspectRatio: 1,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return BoundingBoxImage(
                      image: imageProvider,
                      // Original image's intrinsic size the box coordinates
                      // were computed against (update to match your model's
                      // input image dimensions).
                      originalImageSize: const Size(1024, 1024),
                      boundingBox: result.boundingBox,
                      boxColor: Colors.red,
                      boxWidth: 3,
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 32),
            // Detection details
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: DetectionDetails(result: result),
            ),
          ],
        ),
      ),
    );
  }
}

/// Displays an image and overlays a red bounding box scaled to fit
/// however the image is actually laid out on screen.
class BoundingBoxImage extends StatelessWidget {
  final ImageProvider image;
  final Size originalImageSize;
  final Rect boundingBox;
  final Color boxColor;
  final double boxWidth;

  const BoundingBoxImage({
    super.key,
    required this.image,
    required this.originalImageSize,
    required this.boundingBox,
    this.boxColor = Colors.red,
    this.boxWidth = 3,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final displaySize =
            Size(constraints.maxWidth, constraints.maxHeight);

        return Stack(
          fit: StackFit.expand,
          children: [
            Image(
              image: image,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => Container(
                color: Colors.grey.shade200,
                alignment: Alignment.center,
                child: const Icon(Icons.image, size: 64, color: Colors.grey),
              ),
            ),
            CustomPaint(
              size: displaySize,
              painter: BoundingBoxPainter(
                boundingBox: boundingBox,
                originalImageSize: originalImageSize,
                displaySize: displaySize,
                color: boxColor,
                strokeWidth: boxWidth,
              ),
            ),
          ],
        );
      },
    );
  }
}

class BoundingBoxPainter extends CustomPainter {
  final Rect boundingBox;
  final Size originalImageSize;
  final Size displaySize;
  final Color color;
  final double strokeWidth;

  BoundingBoxPainter({
    required this.boundingBox,
    required this.originalImageSize,
    required this.displaySize,
    required this.color,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scaleX = displaySize.width / originalImageSize.width;
    final scaleY = displaySize.height / originalImageSize.height;

    final scaledRect = Rect.fromLTRB(
      boundingBox.left * scaleX,
      boundingBox.top * scaleY,
      boundingBox.right * scaleX,
      boundingBox.bottom * scaleY,
    );

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawRect(scaledRect, paint);
  }

  @override
  bool shouldRepaint(covariant BoundingBoxPainter oldDelegate) {
    return oldDelegate.boundingBox != boundingBox ||
        oldDelegate.originalImageSize != originalImageSize ||
        oldDelegate.displaySize != displaySize ||
        oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}

/// Renders the text block with the detection metadata, matching the
/// "Detected object / Category / trackingId / ..." layout.
class DetectionDetails extends StatelessWidget {
  final DetectionResult result;

  const DetectionDetails({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final confidencePercent = (result.confidence * 100).toStringAsFixed(0);

    final rows = <String>[
      'Detected object: ${result.detectedObject}',
      'Category: ${result.category}',
      'trackingId: ${result.trackingId ?? 'null'}',
      'entityId: ${result.entityId}',
      'boundingBox: (${result.boundingBox.left.toInt()}, '
          '${result.boundingBox.top.toInt()}) - '
          '(${result.boundingBox.right.toInt()}, '
          '${result.boundingBox.bottom.toInt()})',
      'Confidence: $confidencePercent%',
      'Category Label is : ${result.categoryLabel}',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: rows
          .map(
            (text) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.black87,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}