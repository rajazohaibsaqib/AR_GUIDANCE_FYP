import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:ar_guidance_fyp/Global/Global.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

class SimpleVideo1 extends StatefulWidget {
  const SimpleVideo1({super.key});

  @override
  State<SimpleVideo1> createState() => _SimpleVideo1State();
}

class _SimpleVideo1State extends State<SimpleVideo1> {
  VideoPlayerController? _videoController;
  String? _localVideoPath;
  List<dynamic> _detectionResults = [];
  String cameraMode = "0";
  bool _videoSelected = false;
  bool _isPlaying = false;
  Timer? _syncTimer;

  // HUD states
  String trafficLightImg = "nolight.png";
  String trafficLightText = "No Light Detected";
  List<String> detectedText = [];
  List<String> speedLimits = [];
  bool showLeft = false, showRight = false, showStop = false, showNoPark = false;
  int _currentTextIndex = 0, _currentSpeedIndex = 0;

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  Future<void> _pickAndUploadVideo() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickVideo(source: ImageSource.gallery);
    if (pickedFile == null) return;

    setState(() {
      _localVideoPath = pickedFile.path;
      _videoSelected = true;
    });

    await _uploadVideo(File(pickedFile.path));
    _initializeVideoPlayer();
  }

  Future<void> _uploadVideo(File videoFile) async {
    final uri = Uri.parse("http://192.168.138.81:5000/frontend/video/detection"); // Change for production
    final request = http.MultipartRequest("POST", uri)
      ..fields['user_id'] = currentUser.toString()
      ..fields['camera_mode'] = cameraMode
      ..files.add(await http.MultipartFile.fromPath('file', videoFile.path));

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      _detectionResults = data["detections"];
      print("Detections received: ${_detectionResults.length}");
    } else {
      print("Upload error: ${response.statusCode}");
    }
  }

  void _initializeVideoPlayer() async {
    if (_localVideoPath == null) return;

    _videoController = VideoPlayerController.file(File(_localVideoPath!));
    await _videoController!.initialize();
    _videoController!.play();
    _isPlaying = true;

    _videoController!.addListener(() {
      if (_videoController!.value.position >= _videoController!.value.duration &&
          !_videoController!.value.isPlaying) {
        _syncTimer?.cancel();
        _isPlaying = false;
      }
    });

    _startDetectionSync();

    setState(() {});
  }

  void _startDetectionSync() {
    _syncTimer = Timer.periodic(const Duration(milliseconds: 500), (_) {
      if (!_videoController!.value.isInitialized || !_isPlaying) return;

      final seconds = _videoController!.value.position.inSeconds;

      final match = _detectionResults.firstWhere(
        (item) => item["frame"] ~/ 30 == seconds,
        orElse: () => null,
      );

      if (match != null) _updateHUDFromDetection(match["detected_objects"]);
    });
  }

  void _updateHUDFromDetection(List<dynamic> objects) {
    trafficLightImg = "nolight.png";
      trafficLightText = "No Light Detected";
      detectedText.clear();
      speedLimits.clear();
      showLeft = showRight = showStop = showNoPark = false;

      for (var obj in objects) {
        switch (obj["detected_object"]) {
          case "red":
          case "yellow":
          case "green":
            trafficLightImg = "v_${obj["detected_object"]}.png";
            trafficLightText = obj["detected_object"] == "red"
                ? "Stop!"
                : obj["detected_object"] == "yellow"
                    ? "Ready!"
                    : "Go!";
            break;
          case "textsignboard":
            detectedText.add(obj["text"]);
            break;
          case "speed":
            speedLimits.add(obj["text"]);
            break;
          case "left":
            showLeft = true;
            break;
          case "right":
            showRight = true;
            break;
          case "stop":
            showStop = true;
            break;
          case "noparking":
            showNoPark = true;
            break;
        }
      }

      _currentTextIndex = (_currentTextIndex + 1) % (detectedText.isEmpty ? 1 : detectedText.length);
      _currentSpeedIndex = (_currentSpeedIndex + 1) % (speedLimits.isEmpty ? 1 : speedLimits.length);
    setState(() {
      
    });
  }

  @override
  void dispose() {
    _syncTimer?.cancel();
    _videoController?.dispose();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned(
            top: 16,
            left: 16,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          for (var i in ["0", "1", "2"])
            Positioned(
              top: 16,
              left: 100 + int.parse(i) * 80,
              child: TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: cameraMode == i ? Colors.grey : Colors.red,
                ),
                onPressed: () => setState(() => cameraMode = i),
                child: Text("Mode $i", style: const TextStyle(color: Colors.white)),
              ),
            ),
          Center(
            child: _videoSelected && _videoController != null
                ? _videoController!.value.isInitialized
                    ? AspectRatio(
                        aspectRatio: _videoController!.value.aspectRatio,
                        child: VideoPlayer(_videoController!),
                      )
                    : const CircularProgressIndicator()
                : GestureDetector(
                    onTap: _pickAndUploadVideo,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.video_library, size: 80, color: Colors.white),
                        SizedBox(height: 10),
                        Text("Tap to Select Video", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
          ),
          if (_videoSelected)
            Positioned(
              bottom: 15,
              left: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    if (showLeft) Image.asset('assets/images/left_indicator.png', height: 35),
                    Column(
                      children: [
                        Image.asset('assets/images/$trafficLightImg', height: 45),
                        Text(trafficLightText, style: const TextStyle(color: Colors.white)),
                      ],
                    ),
                    Column(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 20,
                          child: Text(
                            speedLimits.isEmpty ? "00" : speedLimits[_currentSpeedIndex],
                            style: const TextStyle(color: Colors.black),
                          ),
                        ),
                        const Text("Speed", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                    if (showRight) Image.asset('assets/images/right_indicator.png', height: 35),
                    if (showStop) Image.asset('assets/images/stop.png', height: 30),
                    if (showNoPark) Image.asset('assets/images/noparking.jpg', height: 30),
                    Text(
                      detectedText.isEmpty ? "No Text" : detectedText[_currentTextIndex],
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
