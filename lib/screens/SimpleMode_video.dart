import 'dart:async';
import 'dart:io';
import 'package:ar_guidance_fyp/Global/Global.dart';
import 'package:ar_guidance_fyp/Services/api.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

class SimplemodeVideo extends StatefulWidget {
  const SimplemodeVideo({super.key});

  @override
  State<SimplemodeVideo> createState() => _SimplemodeVideoState();
}

class _SimplemodeVideoState extends State<SimplemodeVideo> {
  VideoPlayerController? _videoController;
  Timer? _frameTimer;
  bool _isPlaying = false;
  String? _localVideoPath;
  String cameraMode = "0";

  String _trafficlights = "nolight.png";
  String _trafficLightsText = "No Lights Detect";

  bool _leftDetect = false;
  bool _rightDetect = false;
  List<String> detectedtext = ["Text Detected"];
  List<String> speedLimit = [];
  int _currentTextIndex = 0;
  int _currentSpeedIndex = 0;
  bool volumn = true, left = false, right = false, nopark = false, stop = false;
  bool istextscrolling = false;
  bool isspeedscroll = false;

  bool _videoSelected = false; // 👈 Added flag to track video selection

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  Future<void> _initializeVideo() async {
    _localVideoPath = await _pickVideoFromGallery();
    if (_localVideoPath == null) return;

    _videoController = VideoPlayerController.file(File(_localVideoPath!));
    await _videoController!.initialize();

    _videoController!.addListener(() {
      if (_videoController!.value.position >= _videoController!.value.duration &&
          !_videoController!.value.isPlaying) {
        _onVideoEnd();
      }
    });

    setState(() {
      _videoSelected = true;
    });

    _videoController!.play();
    _isPlaying = true;

    _startFrameCapture();
    _startTextScrolling();
    _startSpeedTextScrolling();
  }

  void _onVideoEnd() {
    _frameTimer?.cancel();
    _isPlaying = false;
  }

  Future<String?> _pickVideoFromGallery() async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickVideo(source: ImageSource.gallery);
      return pickedFile?.path;
    } catch (e) {
      return null;
    }
  }

  void _startTextScrolling() {
    istextscrolling = true;
    Timer.periodic(const Duration(seconds: 3), (timer) {
      if (detectedtext.isNotEmpty) {
        setState(() {
          _currentTextIndex = (_currentTextIndex + 1) % detectedtext.length;
        });
      }
      if (_currentTextIndex == detectedtext.length) {
        istextscrolling = false;
      }
    });
  }

  void _startSpeedTextScrolling() {
    isspeedscroll = true;
    Timer.periodic(const Duration(seconds: 3), (timer) {
      if (speedLimit.isNotEmpty) {
        setState(() {
          _currentSpeedIndex = (_currentSpeedIndex + 1) % speedLimit.length;
        });
      }
      if (_currentSpeedIndex == speedLimit.length) {
        isspeedscroll = false;
      }
    });
  }

  void _startFrameCapture() {
    const interval = Duration(seconds: 1);
    _frameTimer = Timer.periodic(interval, (timer) async {
      if (!_videoController!.value.isInitialized || !_isPlaying) return;

      final pos = _videoController!.value.position;
      final thumb = await VideoThumbnail.thumbnailFile(
        video: _localVideoPath!,
        imageFormat: ImageFormat.JPEG,
        timeMs: pos.inMilliseconds,
        quality: 75,
      );

      if (thumb != null) {
        final file = XFile(thumb);
        _processFrame(file);
      }
    });
  }

  Future<void> _processFrame(XFile frameFile) async {
    try {
      final data = await API().simpleModeApi(frameFile, cameraMode);
      if (data == 400) return;

      _trafficlights = "nolight.png";
      _trafficLightsText = "No Lights Detect";
      detectedtext.clear();
      speedLimit.clear();
      _leftDetect = false;
      _rightDetect = false;
      left = right = nopark = stop = false;

      for (var element in data["detected_objects"]) {
        switch (element["detected_object"]) {
          case "red":
          case "yellow":
          case "green":
            if (selectedcv?.toLowerCase() == "yes") {
              _trafficlights = "v_${element["detected_object"]}.png";
              _trafficLightsText = element["detected_object"] == "red"
                  ? "Stop!"
                  : element["detected_object"] == "yellow"
                      ? "Ready!"
                      : "Go!";
            }
            break;
          case "textsignboard":
            if (selecteddvp?.toLowerCase() == "yes") {
              detectedtext.add(element['text']);
            }
            break;
          case "speed":
            if (selecteddvp?.toLowerCase() == "yes") {
              speedLimit.add(element['text']);
            }
            break;
          case "left":
            if (selecteddvp?.toLowerCase() == "yes") {
              left = true;
            }
            break;
          case "right":
            if (selecteddvp?.toLowerCase() == "yes") {
              right = true;
            }
            break;
          case "noparking":
            if (selecteddvp?.toLowerCase() == "yes") {
              nopark = true;
            }
            break;
          case "stop":
            if (selecteddvp?.toLowerCase() == "yes") {
              stop = true;
            }
            break;
          case "car":
          case "bus":
          case "truck":
          case "bike":
            if (data["camera_mode"] == 1 && selectedpvp?.toLowerCase() == "yes") {
              _leftDetect = true;
            } else if (data["camera_mode"] == 2 && selectedpvp?.toLowerCase() == "yes") {
              _rightDetect = true;
            }
            break;
        }
      }

      if (speedLimit.isNotEmpty && !isspeedscroll) _startSpeedTextScrolling();
      if (detectedtext.isNotEmpty && !istextscrolling) _startTextScrolling();

      setState(() {});
    } catch (_) {}
  }

  @override
  void dispose() {
    _frameTimer?.cancel();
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
      backgroundColor: const Color.fromARGB(255, 1, 31, 87),
      body: Stack(
        children: [
          // BACK BUTTON
          Positioned(
            top: 16,
            left: 16,
            child: IconButton(
              icon: const Icon(Icons.arrow_back_sharp, color: Colors.white, size: 30),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          // CAMERA MODE BUTTONS
          for (var i in ["0", "1", "2"])
            Positioned(
              top: 16,
              left: 100 + (int.parse(i) * 80),
              child: TextButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: cameraMode == i ? Colors.grey : Colors.red,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(1)),
                ),
                onPressed: () => setState(() => cameraMode = i),
                child: Text(i, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),

          // VOLUME TOGGLE
          Positioned(
            top: 20,
            right: 20,
            child: IconButton(
              iconSize: 30,
              color: Colors.white,
              onPressed: () => setState(() => volumn = !volumn),
              icon: volumn ? const Icon(Icons.volume_up) : const Icon(Icons.volume_off),
            ),
          ),

          // VIDEO DISPLAY AREA
          Positioned(
            top: 60,
            left: 16,
            right: 16,
            bottom: 20,
            child: _videoSelected
                ? _videoController != null && _videoController!.value.isInitialized
                    ? AspectRatio(
                        aspectRatio: _videoController!.value.aspectRatio,
                        child: VideoPlayer(_videoController!),
                      )
                    : const Center(child: CircularProgressIndicator())
                : Center(
                    child: GestureDetector(
                      onTap: _initializeVideo,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.video_library, size: 80, color: Colors.white),
                          SizedBox(height: 10),
                          Text("Select Video", style: TextStyle(color: Colors.white, fontSize: 20)),
                        ],
                      ),
                    ),
                  ),
          ),

          // HUD OVERLAY BAR
          if (_videoSelected && _videoController != null && _videoController!.value.isInitialized)
            Positioned(
              bottom: 15,
              left: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    if (_leftDetect) Image.asset('assets/images/left_indicator.png', height: 35),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset('assets/images/$_trafficlights', height: 45),
                        Text(_trafficLightsText, style: const TextStyle(color: Colors.white)),
                      ],
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(width: 2, color: Colors.red),
                            color: Colors.white,
                          ),
                          child: Center(
                            child: Text(
                              speedLimit.isEmpty ? "00" : speedLimit[_currentSpeedIndex],
                              style: const TextStyle(color: Colors.black, fontSize: 15),
                            ),
                          ),
                        ),
                        const Text("Speed Limit", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                    if (left) const Icon(Icons.turn_left, size: 30, color: Colors.white),
                    if (right) const Icon(Icons.turn_right, size: 30, color: Colors.white),
                    if (nopark) Image.asset('assets/images/noparking.jpg', height: 30),
                    if (stop) Image.asset('assets/images/stop.png', height: 30),
                    Text(
                      detectedtext.isEmpty ? "No Text" : detectedtext[_currentTextIndex],
                      style: const TextStyle(color: Colors.white),
                    ),
                    if (_rightDetect) Image.asset('assets/images/right_indicator.png', height: 35),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
