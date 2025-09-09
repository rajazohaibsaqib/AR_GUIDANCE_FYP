import 'dart:async';
import 'package:ar_guidance_fyp/Services/api.dart';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
class CameraButtonScreen extends StatefulWidget {
  const CameraButtonScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _CameraButtonScreenState createState() => _CameraButtonScreenState();
}

class _CameraButtonScreenState extends State<CameraButtonScreen> {
  CameraController? _cameraController;
  Timer? _timer;
  String _selectedMode = "";

  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    final frontCamera = cameras.first;
    _cameraController = CameraController(frontCamera, ResolutionPreset.high);
    await _cameraController!.initialize();
    if (mounted) setState(() {});
  }

  void _startCapture(String modeCode) async {
    _selectedMode = modeCode;
    await _initializeCamera();

    _timer?.cancel(); // Cancel any existing timer

    _timer = Timer.periodic(Duration(seconds: 5), (_) async {
      if (!_cameraController!.value.isInitialized) return;

      try {
        final tempDir = await getTemporaryDirectory();
        final filePath = path.join(tempDir.path, '${DateTime.now().millisecondsSinceEpoch}.jpg');
        final file = await _cameraController!.takePicture();
        var response = await API().simpleModeApi(file,_selectedMode);
        
      /*  final file = await _cameraController!.takePicture();

        final bytes = await file.readAsBytes();
        img.Image capturedImage = img.decodeImage(bytes)!;

        // Rotate image 90° clockwise to get portrait mode (based on your backend expectation)
        img.Image rotatedImage = img.copyRotate(capturedImage, angle:-180);

        // Save rotated image temporarily
        final tempDir = await getTemporaryDirectory();
        final rotatedFilePath = path.join(tempDir.path, '${DateTime.now().millisecondsSinceEpoch}_rotated.jpg');
        final rotatedFile = File(rotatedFilePath)..writeAsBytesSync(img.encodeJpg(rotatedImage));
        final rotatedXFile = XFile(rotatedFile.path);
        var response = await API().simpleModeApi(rotatedXFile,_selectedMode); */
        if (response == 201) {
        //  print("Frame sent successfully");
        } else {
        //  print("Response: $response");
        }
      } catch (e) {
      //  print("Error: $e");
      }
    });
  }

  void _stopCapture() {
    _timer?.cancel();
    _cameraController?.dispose();
    setState(() {
      _cameraController = null;
    });
  }

  @override
  void dispose() {
    _stopCapture();
    super.dispose();
  }

  Widget _buildCameraPreview() {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return Center(child: Text('Camera preview'));
    }
    return AspectRatio(
      aspectRatio: _cameraController!.value.aspectRatio,
      child: CameraPreview(_cameraController!),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Camera Modes")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(onPressed: () => _startCapture("0"), child: Text("Front")),
          ElevatedButton(onPressed: () => _startCapture("1"), child: Text("Left")),
          ElevatedButton(onPressed: () => _startCapture("2"), child: Text("Right")),
          SizedBox(height: 20),
          Expanded(child: _buildCameraPreview()),
          if (_cameraController != null)
            ElevatedButton(
              onPressed: _stopCapture,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text("Stop"),
            ),
        ],
      ),
    );
  }
}
