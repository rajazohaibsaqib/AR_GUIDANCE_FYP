import 'dart:async';
import 'dart:io';
import 'package:ar_guidance_fyp/Global/Global.dart';
import 'package:ar_guidance_fyp/Services/api.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as path;
class Simplemode extends StatefulWidget {
  const Simplemode({super.key});

  @override
  State<Simplemode> createState() => _SimplemodeState();
}

class _SimplemodeState extends State<Simplemode> {
  CameraController? _cameraController;
  bool _isStream=false;
  XFile? _latestFrame;
  bool volumn=true;
  String cameraMode="0";
  String _trafficlights="nolight.png";
  String _trafficLightsText="No Lights Detect";
  bool _leftDetect=false;
  bool _rightDetect=false;
  List<String> detectedtext=[];
  bool left=false,right=false,nopark=false,stop=false;
  int _currentTextIndex=0;
  int _currentSpeedIndex=0;
  List<String> speedLimit=[];
  bool istextscrolling=false;
  bool isspeedscroll=false;

  // For Voice Guidance
/*  FlutterTts flutterTts=FlutterTts();
  String _lastSpokenMessage="";
  Timer? _speechCooldownTimer;*/
  @override
  void initState() {
    super.initState();
    _initializeCamera();
  //  _initTts();
    
  }

/*  Future<void> _initTts()async{
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.setVolume(volumn?1.0:0.0);
  }
  // Function for text to voice
  Future<void> _speak(String text) async {
    if (!volumn || text.isEmpty || text == _lastSpokenMessage) return;
    
    // Cancel any ongoing speech
    await flutterTts.stop();
    
    // Speak the new message
    await flutterTts.speak(text);
    
    // Update last spoken message
    _lastSpokenMessage = text;
    
    // Set a cooldown period (3 seconds) before the same message can be spoken again
    _speechCooldownTimer?.cancel();
    _speechCooldownTimer = Timer(const Duration(seconds: 3), () {
      _lastSpokenMessage = "";
    });
  }*/
  Future<void> _initializeCamera()async{
    final cameras=await availableCameras();
    final camera=cameras.first;
    _cameraController=CameraController(
      camera,
      ResolutionPreset.high,
      enableAudio: false
    );
    await _cameraController!.initialize();

    setState(() {
      SystemChrome.setPreferredOrientations(
      [
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight
      ]);
    });
    _startFrameCapture();
  }
  void _startFrameCapture(){
    _isStream=true;
    _captureandSend();
    Timer.periodic(Duration(seconds: 5),(timer){
      if(!_isStream){
        timer.cancel();
      }else{
        _captureandSend();
      }
    });
  }
  void _startTextScrolling() {
  istextscrolling=true;
  Timer.periodic(Duration(seconds: 3), (timer) {
    if (detectedtext.isNotEmpty) {
      setState(() {
        _currentTextIndex = (_currentTextIndex + 1) % detectedtext.length;
      //  _speak("Sign says: ${detectedtext[_currentTextIndex]}");
      });
    }
    if(_currentTextIndex==detectedtext.length){
      istextscrolling=false;
    }
  });
  
}
  void _startSpeedTextScrolling() {
  isspeedscroll=true;
  Timer.periodic(Duration(seconds: 3), (timer) {

    if (speedLimit.isNotEmpty) {
      setState(() {
        _currentSpeedIndex = (_currentSpeedIndex + 1) % speedLimit.length;
    //    _speak("Speed limit ${speedLimit[_currentSpeedIndex]}");
      });
      if(_currentSpeedIndex==speedLimit.length){
        isspeedscroll=false;
      }
    }
  });
}

  Future<void> _captureandSend()async{
  if(_cameraController==null ||!_cameraController!.value.isInitialized || !_isStream) return;
  try {
     /* XFile frame=await _cameraController!.takePicture();
      setState(() {
        _latestFrame=frame;
      });
      */
      XFile original = await _cameraController!.takePicture();
final bytes = await original.readAsBytes();
img.Image? decodedImage = img.decodeImage(bytes);

if (decodedImage == null) return;

// Rotate 90° counterclockwise
img.Image rotatedImage = img.copyRotate(decodedImage, angle: -90);

// Save rotated image temporarily
final tempDir = await getTemporaryDirectory();
final rotatedFilePath = path.join(tempDir.path, '${DateTime.now().millisecondsSinceEpoch}_rotated.jpg');
final rotatedFile = File(rotatedFilePath)..writeAsBytesSync(img.encodeJpg(rotatedImage));

// Convert to XFile
XFile rotatedXFile = XFile(rotatedFile.path);

setState(() {
  _latestFrame = rotatedXFile;
});



    //handle results later
  
    var data=await API().simpleModeApi(_latestFrame!,cameraMode);

      if (data == 400) {
      //  print("Error in returning data");
      } else {
        _trafficlights = "nolight.png";
        _trafficLightsText = "No Lights Detect";
      //  detectedtext.clear();
      //  speedLimit.clear();
        _leftDetect =false;
       _rightDetect = false;
        left = right = nopark = stop = false;

        for (var element in data["detected_objects"]) {
          switch (element["detected_object"]) {
            case "red":
            case "yellow":
            case "green":
              if(selectedcv=="Yes"||selectedcv=='yes'){
              _trafficlights = "v_${element["detected_object"]}.png";
              _trafficLightsText = element["detected_object"] == "red"
                  ? "Stop!"
                  : element["detected_object"] == "yellow"
                      ? "Ready!"
                      : "Go!";
              // Voice Guidance
       //       _speak(_trafficLightsText);
              }
              break;
            case "textsignboard":
              if(selecteddvp=="Yes"||selecteddvp=="yes"){
              detectedtext.add(element['text']);
              // if (element['text'].isNotEmpty) {
              //     _speak("Sign says: ${element['text']}");
              //   }
              }
              break;
            case "speed":
            if(selecteddvp=="Yes"||selecteddvp=="yes"){
              speedLimit.add(element['text']);
             
            }
              break;
            case "left":
              if(selecteddvp=="Yes"||selecteddvp=="yes"){
              left = true;
        //      _speak("Left turn ahead");
              }
              break;
            case "right":
              if(selecteddvp=="Yes"||selecteddvp=="yes"){
              right = true;
        //      _speak("Right turn ahead");
              }
              break;
            case "noparking":
              if(selecteddvp=="Yes"||selecteddvp=="yes"){
              nopark = true;
        //      _speak("No parking area");
              }
              break;
            case "stop":
              if(selecteddvp=="Yes"||selecteddvp=="yes"){
              stop = true;
        //       _speak("Stop sign ahead");
              }
              break;
            case "car":
            case "bus":
            case "bike":
            case "truck":
            // for now remove distance
            //  double distance = double.tryParse(element["distance"] ?? "0") ?? 0;
            //  double threshold = double.tryParse(perithreshvalue ?? "0") ?? 0;  && distance <= threshold
              
              // for Distance vision
              if ((selecteddvp == "Yes" || selecteddvp == "yes") ) {
                if (data["camera_mode"] == 0) {
                  // decide later that how to display on AR
          //        _speak("Vehicle Ahead");
                }
              }              

              // for peripheral vision
              if ((selectedpvp == "Yes" || selectedpvp == "yes") ) {
                if (data["camera_mode"] == 1) {
                  _leftDetect = true;
           //       _speak("Vehicle approaching from left");
                } else if (data["camera_mode"] == 2) {
                  _rightDetect = true;
            //      _speak("Vehicle approaching from right");
                }
              }
              break;
          }
        }
        if(speedLimit.isNotEmpty&&isspeedscroll==false){
          _startSpeedTextScrolling();
        }
        if(detectedtext.isNotEmpty&&istextscrolling==false){
          _startTextScrolling();
        }
        setState(() {});
      }
  } catch (e) {
   // print(e);
  }
  }
  @override
  void dispose() {

//    _speechCooldownTimer?.cancel();
//    flutterTts.stop();
    _cameraController?.dispose();
    _isStream=false;
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown
    ]);
    super.dispose();
  } 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 1, 31, 87),
      body: Stack(
        children: [
          Positioned(
                top: 16,
                left: 16,
                child: IconButton(
                  icon: Icon(Icons.arrow_back_sharp, color: Colors.white, size: 30),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
             Positioned(
            width: 30,
            top: 16,
            left: 100,
            child: 
            TextButton(style:ElevatedButton.styleFrom(
                backgroundColor:cameraMode=="0"?Colors.grey:Colors.red,
                shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(1))
              ),
              onPressed: (){
              cameraMode="0";
              setState(() {
                
              });
            }, child:Text("0",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),))
            ),
            Positioned(
            width: 30,
            top: 16,
            left: 180,
            child: 
            TextButton(
              style:ElevatedButton.styleFrom(

                backgroundColor:cameraMode=="1"?Colors.grey:Colors.red,
                shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(1))
              ),
              onPressed: (){
              cameraMode="1";
              setState(() {
                
              });
            }, child:Text("1",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),))
            ),
            Positioned(  
            width: 30,
            top: 16,
            left: 250,
            child: 
            TextButton(style:ElevatedButton.styleFrom(
                backgroundColor:cameraMode=="2"?Colors.grey:Colors.red,
                shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(1))
              ),
              onPressed: (){
              cameraMode="2";
              setState(() {
                
              });
            }, child:Text("2",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),))
            ),
               Positioned(
                top: 20,
                right: 20,
                child: IconButton(
            iconSize: 30,
            color: Colors.white,
            onPressed: () {
              setState(() {
                volumn = !volumn;
              });
            },
            icon: volumn
                ? const Icon(Icons.volume_up)
                : const Icon(Icons.volume_off),
          ),
              ),
              
              Positioned(
              top: 60,
              left: 16,
              right: 16,
              bottom: 20,
              child:Stack(
                children: [
                  Positioned.fill(child:_cameraController != null && _cameraController!.value.isInitialized?
                  CameraPreview(_cameraController!):
                  Center(child: CircularProgressIndicator())
                  )
                ]
              )),
      
              if(_cameraController != null && _cameraController!.value.isInitialized)
               Positioned(
                bottom: 15,
                left: 20,
                right: 20,
                child:    Container(
                      width: MediaQuery.of(context).size.width-200,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                      decoration: BoxDecoration(
                        color:Colors.black.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          if(_leftDetect)
                          Image.asset('assets/images/left_indicator.png', height: 30), 

                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset('assets/images/$_trafficlights', height: 45),
                              Text(_trafficLightsText, style: TextStyle(color: Colors.white)),
                            ],
                           ),
                           Column(
                               mainAxisSize: MainAxisSize.min,
                             children: [
                               Container(
                                decoration: BoxDecoration(
                                  border: Border.all(width: 2,color: const Color.fromARGB(255, 150, 21, 11)),
                                  shape: BoxShape.circle,
                                  color: Colors.white
                                ),
                                height: 40,
                                width: 40,
                                 child: Center(child: Text(speedLimit.isEmpty?"00":
                                 speedLimit[_currentSpeedIndex],style: TextStyle(color: Colors.black,fontSize: 15),),),
                               ),
                               Text("Speed Limit",style: TextStyle(color: Colors.white),)
                             ],
                           ),
                          
                          if(left)
                          Icon(Icons.turn_left,size: 30,color: Colors.white,),
                          if(right)
                          Icon(Icons.turn_right,size: 30,color: Colors.white,),
                          if(nopark)
                          Image.asset('assets/images/noparking.jpg', height: 30), 
                          if(stop)
                          Image.asset('assets/images/stop.png', height: 30),           
                          //TextBoard   
                          Text(detectedtext.isEmpty?"No Text":
                            detectedtext[_currentTextIndex],style: TextStyle(color: Colors.white),),  
                         
                         if(_rightDetect)
                         Image.asset('assets/images/right_indicator.png', height: 30), 
                               
                        ],
                      ),
                    ),
                    ),
        ],
      )
   );
  }
}