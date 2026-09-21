import 'package:flutter/material.dart';

import 'package:ar_flutter_plugin_plus/ar_flutter_plugin_plus.dart';
import 'package:ar_flutter_plugin_plus/datatypes/config_planedetection.dart';
import 'package:ar_flutter_plugin_plus/datatypes/node_types.dart';

import 'package:ar_flutter_plugin_plus/managers/ar_anchor_manager.dart';
import 'package:ar_flutter_plugin_plus/managers/ar_object_manager.dart';
import 'package:ar_flutter_plugin_plus/managers/ar_session_manager.dart';
import 'package:ar_flutter_plugin_plus/managers/ar_location_manager.dart';

import 'package:ar_flutter_plugin_plus/models/ar_anchor.dart';
import 'package:ar_flutter_plugin_plus/models/ar_node.dart';
import 'package:ar_flutter_plugin_plus/models/ar_hittest_result.dart';

import 'package:ar_flutter_plugin_plus/widgets/ar_view.dart';

import 'package:vector_math/vector_math_64.dart' as vector_math;

class WasteBinARScreen extends StatefulWidget {
  const WasteBinARScreen({super.key});

  @override
  State<WasteBinARScreen> createState() => _WasteBinARScreenState();
}

class _WasteBinARScreenState extends State<WasteBinARScreen> {
  ARSessionManager? arSessionManager;
  ARObjectManager? arObjectManager;
  ARAnchorManager? arAnchorManager;
  ARLocationManager? arLocationManager;

  final List<ARAnchor> anchors = [];
  final List<ARNode> nodes = [];

  bool modelPlaced = false;

  @override
  void dispose() {
    arSessionManager?.dispose();
    super.dispose();
  }

  void onARViewCreated(
    ARSessionManager sessionManager,
    ARObjectManager objectManager,
    ARAnchorManager anchorManager,
    ARLocationManager locationManager,
  ) {
    arSessionManager = sessionManager;
    arObjectManager = objectManager;
    arAnchorManager = anchorManager;
    arLocationManager = locationManager;

    arSessionManager!.onInitialize(
      showFeaturePoints: false,
      showPlanes: true,
      showWorldOrigin: false,
    );

    arObjectManager!.onInitialize();

    arSessionManager!.onPlaneOrPointTap = onPlaneTapped;
  }

  Future<void> onPlaneTapped(
    List<ARHitTestResult> hitTestResults,
  ) async {
    if (modelPlaced) {
      return;
    }

    if (hitTestResults.isEmpty) {
      return;
    }

    // Use the first detected hit position
    final planeHit = hitTestResults.first;

    // Create an AR anchor at the tapped position
    final anchor = ARPlaneAnchor(
      transformation: planeHit.worldTransform,
    );

    final bool? anchorAdded =
        await arAnchorManager!.addAnchor(anchor);

    if (anchorAdded != true) {
      return;
    }

    anchors.add(anchor);

    // Create the 3D waste bin
    final node = ARNode(
      type: NodeType.localGLB,
      uri: 'assets/models/waste_bin.glb',
      scale: vector_math.Vector3(
        0.2,
        0.2,
        0.2,
      ),
      position: vector_math.Vector3(
        0.0,
        0.0,
        0.0,
      ),
      rotation: vector_math.Vector4(
        1.0,
        0.0,
        0.0,
        0.0,
      ),
      name: 'waste_bin',
    );

    final bool? nodeAdded =
        await arObjectManager!.addNode(
      node,
      planeAnchor: anchor,
    );

    if (nodeAdded == true) {
      nodes.add(node);

      setState(() {
        modelPlaced = true;
      });
    }
  }

  Future<void> removeWasteBin() async {
    for (final node in nodes) {
      await arObjectManager?.removeNode(node);
    }

    for (final anchor in anchors) {
      await arAnchorManager?.removeAnchor(anchor);
    }

    nodes.clear();
    anchors.clear();

    setState(() {
      modelPlaced = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        title: const Text('AR Waste Bin'),
      ),

      body: Stack(
        children: [
          // AR CAMERA VIEW
          ARView(
            onARViewCreated: onARViewCreated,
            planeDetectionConfig:
                PlaneDetectionConfig.horizontalAndVertical,
          ),

          // INSTRUCTION
          Positioned(
            top: 20,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.65),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                modelPlaced
                    ? 'Waste bin placed'
                    : 'Move your phone slowly and tap on the ground',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ),
          ),

          // REMOVE BUTTON
          if (modelPlaced)
            Positioned(
              bottom: 30,
              left: 30,
              right: 30,
              child: ElevatedButton.icon(
                onPressed: removeWasteBin,
                icon: const Icon(Icons.delete),
                label: const Text('Remove Waste Bin'),
              ),
            ),
        ],
      ),
    );
  }
}