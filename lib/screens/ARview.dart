import 'dart:async';
import 'package:ar_guidance_fyp/Global/Global.dart';
import 'package:ar_guidance_fyp/Services/api.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Arview extends StatefulWidget {
  const Arview({super.key});

  @override
  State<Arview> createState() => _ArviewState();
}

class _ArviewState extends State<Arview> {
  Timer? timer;
  bool left_ind=false,right_ind=false;
  bool turn_left=false,turn_right=false;
  String light="white",lightText="";
  String speed="00";
  bool isspeed=false;
  bool islight=false;  
  String textsign="";
  bool stop=false;
  bool noparking=false;
  // Voice Guidance 
  FlutterTts flutterTts=FlutterTts();
  String _lastSpokenMessage="";
  Timer? _speechCooldownTimer;
  // For blinking 
  bool left_visible=true;
  bool right_visible=true;
  Timer? _blinktimer;
/*  void _showAlertMessgae(BuildContext context){
    showDialog(context: context, builder:(context){
      return AlertDialog(
        title: Text("Alert!"),
        content: Text("Error in Loading Data!"),
        actions: [
          TextButton(onPressed: () async {
          Navigator.pushReplacement(context,MaterialPageRoute(builder:(context)=> Home()));
          }, child:Text("OK")), 
        ],
      );
    });
  }*/
   
  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight
    ]);
   loadData();
  _initTts();
  _startBlinking();

  }
  bool _blinkingActive = false;

void _startBlinking() {
  if (_blinktimer != null && _blinktimer!.isActive) return; // Already blinking

  _blinkingActive = true;
  _blinktimer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
    if (!_blinkingActive) {
      timer.cancel();
      return;
    }

    // Only toggle if the indicators are active
    if (left_ind || right_ind) {
      setState(() {
        if (left_ind) left_visible = !left_visible;
        if (right_ind) right_visible = !right_visible;
      });
    }
  });
}

void _stopBlinking() {
  _blinkingActive = false;
  _blinktimer?.cancel();
  setState(() {
    left_visible = true;
    right_visible = true;
  });
}

  Future<void> _initTts()async{
    await flutterTts.setLanguage('en-US');
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.setVolume(
      volumnofvoice=="low"?0.1:
      volumnofvoice=="medium"?0.5:
      1.0
    );
    await flutterTts.awaitSpeakCompletion(true);

  }

  String _formatTextInTwoWordsPerLine(String text) {
  List<String> words = text.split(' ');
  List<String> lines = [];
  for (int i = 0; i < words.length; i += 2) {
    String line = words[i];
    if (i + 1 < words.length) {
      line += ' ${words[i + 1]}';
    }
    lines.add(line);
  }  String result = lines.join('\n');
  print("Formatted Text:\n$result");
  return result;
}

   Future<void> _speak(String text) async {
    if (text.isEmpty || text == _lastSpokenMessage) return;
    
    // Cancel any ongoing speech
    await flutterTts.stop();
    
    // Speak the new message
    await flutterTts.speak(text);
    
    // Update last spoken message
    _lastSpokenMessage = text;
    
    // Set a cooldown period (3 seconds) before the same message can be spoken again
    _speechCooldownTimer?.cancel();
    _speechCooldownTimer = Timer(const Duration(seconds: 5), () {
      _lastSpokenMessage = "";
    });
  }
 Future<void> loadData()async{
  await flutterTts.awaitSpeakCompletion(true);
  _startLogLoop(); 
  }
  Future<void> _startLogLoop() async {
  while (mounted) {
    int code = await API().getHUD();
    if (code == 200) {
      await ShowData(); // wait until all logs processed and TTS finished
    }

    await Future.delayed(const Duration(seconds: 2)); // small pause before next API call
  }
}


// show data function without user preferneces
/*  Future<void> ShowData()async{
      for(int i=0;i<HUDdata.length;i++){
        //clear all before next record
        left_ind=false;
        stop=false;
        right_ind=false;
        isspeed=false;
        islight=false;
        turn_left=false;turn_right=false;
        light="v_nolight";lightText="";
        speed="00";textsign="";
        var log=HUDdata[i];
        if(log.camera_mode==1){
        if(log.detected_object=="car"||log.detected_object=="bike"||log.detected_object=="truck"||log.detected_object=="bus"){
          left_ind=true;
        }
        } 
        if(log.camera_mode==2){
         if(log.detected_object=="car"||log.detected_object=="bike"||log.detected_object=="truck"||log.detected_object=="bus"){
          right_ind=true;
        } }

        if(log.detected_object=="speed"){
          print("speed detect");
          isspeed=true;
          speed=log.alert;
        }
        if(log.detected_object=="red"||log.detected_object=="green"||log.detected_object=="yellow"){
          light="v_${log.detected_object}";
          log.detected_object=="red"?lightText="Stop!":
          log.detected_object=="green"?lightText="Go!":lightText="Ready!";
          islight=true;
        }
        if(log.detected_object=="textsignboard"){
          textsign=log.alert;
        }
        if(log.detected_object=="left"){
          turn_left=true;
        }
        if(log.detected_object=="right"){
          turn_right=true;
        }
        if(log.detected_object=="stop"){
          stop=true;
        }
        setState(() {
          
        });
//      await Future.delayed(Duration(seconds: 2));
      }
    
  }*/
Future<void> ShowData() async {
  for (int i = 0; i < HUDdata.length; i++) {
    // Clear previous state
    left_ind = false;
    stop = false;
    noparking = false;
    right_ind = false;
    isspeed = false;
    islight = false;
    turn_left = false;
    turn_right = false;
    light = "white";
    lightText = "";
    speed = "00";
    textsign = "";

    var log = HUDdata[i];

    String speakText = "";

    // PVP
    if (selectedpvp?.toLowerCase() == "yes") {
      if (log.camera_mode == 1 && ["car", "bike", "truck", "bus"].contains(log.detected_object)) {
        left_ind = true;
        speakText = "${log.detected_object} approaching from left";
      }
      if (log.camera_mode == 2 && ["car", "bike", "truck", "bus"].contains(log.detected_object)) {
        right_ind = true;
        speakText = "${log.detected_object} approaching from right";
      }
    }

    // DVP
    if (selecteddvp?.toLowerCase() == "yes"&&log.camera_mode==0) {
      if (log.detected_object == "noparking") {
        noparking = true;
        speakText = "No parking area";
      }
      if (log.detected_object == "speed") {
        isspeed = true;
        speed = log.alert;
        speakText = "Speed limit $speed";
      }
      if (log.detected_object == "left") {
        turn_left = true;
        speakText = "Left turn ahead";
      }
      if (log.detected_object == "right") {
        turn_right = true;
        speakText = "Right turn ahead";
      }
      if (log.detected_object == "stop") {
        stop = true;
        speakText = "Stop sign ahead";
      }
      if (log.detected_object == "textsignboard") {
        textsign = _formatTextInTwoWordsPerLine(log.alert);
        speakText = textsign;
      }
    }

    // CV
    if (selectedcv?.toLowerCase() == "yes"&&log.camera_mode==0) {
      if (["red", "green", "yellow"].contains(log.detected_object)) {
        light = log.detected_object;
        lightText = log.detected_object == "red"
            ? "Stop!"
            : log.detected_object == "green"
                ? "Go!"
                : "Ready!";
        islight = true;
        speakText = lightText;
      }
    }

    setState(() {}); // 👈 First, update the UI

    await Future.delayed(const Duration(milliseconds: 200)); // Let UI render smoothly

    if (speakText.isNotEmpty) {
      await _speak(speakText); // 👈 Then speak it
    }

    await Future.delayed(const Duration(milliseconds: 300)); // wait before next log
  }

  // Reset blinking states
  left_ind = false;
  right_ind = false;
  setState(() {});
}


 @override
void dispose() {
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown
  ]);

  timer?.cancel();
  _speechCooldownTimer?.cancel();
  _blinktimer?.cancel();
  _stopBlinking();
  super.dispose();
}

  @override
  Widget build(BuildContext context) {
    final screenHeight=MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Transform(
        alignment: Alignment.center,
        transform: Matrix4.rotationY(3.14159),
        child: Stack(
          children: [
               Positioned(
              right: 10,
              child: InkWell(
                onDoubleTap: (){
                  if(SetIconSize=="small"){
                    SetIconSize="medium";
                  }else if(SetIconSize=="medium"){
                    SetIconSize="large";
                  }else{
                    SetIconSize="small";
                  }
                  setState(() {
                    
                  });
                },
                child: Container(
                  height:screenHeight,
                  width: 200,
                  color: Colors.white.withOpacity(0),
                            ),
              )),
              Positioned(
              left: 10,

              child: InkWell(
                onDoubleTap: (){
                    if(volumnofvoice=="low"){
                      volumnofvoice="medium";
                    }else if(volumnofvoice=="medium"){
                      volumnofvoice=="high";
                    }else{
                      volumnofvoice="low";
                    }
                    setState(() {
                      
                    });
                },
                child: Container(
                  height:screenHeight,
                  width: 200,
                  color:Colors.white.withOpacity(0),
                            ),
              )),
            // Left Arrow
            if(right_ind==true)  // change to left after flipping
            Positioned(
              left: 20,
              top: MediaQuery.of(context).size.height / 2 - 30,
              child: 
              Opacity(
                opacity: right_visible?1.0:0.0,
                child: Image.asset(
                      'assets/images/left_indicator.png',
                      width: SetIconSize=="small"?50:SetIconSize=="medium"?70:100,
                      height:  SetIconSize=="small"?50:SetIconSize=="medium"?70:100,
                    ),
              ),
            ),
        
            // Right Arrow
            if(left_ind==true&&left_visible)  // change to right after flipping
            Positioned(
              right: 20,
              top: MediaQuery.of(context).size.height / 2 - 30,
              child:
              Image.asset(
                    'assets/images/right_indicator.png',
                    width: SetIconSize=="small"?50:SetIconSize=="medium"?70:100,
                    height:  SetIconSize=="small"?50:SetIconSize=="medium"?70:100,
                  )
            ),
            // Speed Circle
            if(isspeed==true)
            Positioned(
              left:MediaQuery.of(context).size.width/2-70,
              bottom: 60,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color.fromARGB(255, 236, 2, 2), width: 4),
                ),
                child:Text(
                  speed,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: SetIconSize=="small"?20:
                      SetIconSize=="medium"?70:100,
                      //fontSize: 90,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
            //Stop Sign
            // if(stop)
            // Positioned(
            // left:40,
            // bottom: 60,  
            // child:Image.asset(
            //         'assets/images/stop.png',
            //         width: 120,
            //         height:120,
            //       )
            // ),
            if(stop)
            Positioned(
            left:40,
            bottom: 60,  
            child:
            Container(
                    height: SetIconSize=="small"?60:SetIconSize=="medium"?100:160,
                    width: SetIconSize=="small"?60:SetIconSize=="medium"?100:160,
                    decoration: BoxDecoration(
                    border: Border.all(width:4,color: Colors.white),
                    color: redcolor=="red"?const Color.fromARGB(255, 240, 19, 3):const Color.fromARGB(255, 4, 64, 114),
                    shape: BoxShape.circle
                    ),  
                    child: Center(
                      child: Text("STOP",style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255),fontSize: 
                      SetIconSize=="small"?20:SetIconSize=="medium"?40:60),),
                    ),
                    )
            ),
            // NO parking
            // if(noparking)
            // Positioned(
            // right:40,
            // bottom: 40,  
            // child:Image.asset(
            //         'assets/images/noparking.jpg',
            //         width: 120,
            //         height:120,
            //       )
            // ),
            if(noparking)
            Positioned(
            left:40,
            top: 40,  
            child:Container(
              height: SetIconSize=="small"?60:SetIconSize=="medium"?60:90,
              width:  SetIconSize=="small"?60:SetIconSize=="medium"?60:90,
              color: Colors.white,
              child:Container(
                height: SetIconSize=="small"?60:SetIconSize=="medium"?60:90,
                width:  SetIconSize=="small"?60:SetIconSize=="medium"?60:90,
                decoration:  BoxDecoration(
                    border: Border.all(width:4,color: Colors.red),
                    color:Colors.white,
                    shape: BoxShape.circle

                    ),
                child: Center(child: Text("P",style: TextStyle(color: Colors.black,fontSize:
                  SetIconSize=="small"?40:SetIconSize=="medium"?50:80),),),
              )
            )
            ),
            //  Text sign board
            Positioned(
              top: MediaQuery.of(context).size.height / 2-120,
              left: MediaQuery.of(context).size.width / 2-200,
              right:MediaQuery.of(context).size.width / 2-200 ,
              child: 
              Text(
                textsign,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: SetIconSize=="small"?30:SetIconSize=="medium"?60:70,
                        fontFamily: 'Comic Sans MS'),
                        textAlign: TextAlign.center,
                  ),
            ),
        
            // Right Turn Icon
            if(turn_right)
            Positioned(
              top: MediaQuery.of(context).size.height / 2 - 80,
              left: MediaQuery.of(context).size.width / 2 - 180,
              child:Icon(Icons.turn_left, size: SetIconSize=="small"?35:SetIconSize=="medium"?65:100, color: Colors.white),
            ),
            if(turn_left)
            Positioned(
              top: MediaQuery.of(context).size.height / 2 - 160,
              left: MediaQuery.of(context).size.width / 2 - 180,
              child:Icon(Icons.turn_right, size: SetIconSize=="small"?35:SetIconSize=="medium"?65:100, color: Colors.white),
            ),
        
            // Traffic Light + Stop
            // if(islight==true)
            // Positioned(
            //   top: MediaQuery.of(context).size.height / 2 - 140,
            //   right: 150,
            //   child: Column(
            //     children: [
            //       Image.asset(
            //         'assets/images/$light.png',
            //         width: 50,
            //         height: 120,
            //       ),
            //       const SizedBox(height: 7),
            //       Text(
            //         lightText ,
            //         style: TextStyle(
            //             color: Colors.white,
            //             fontSize: 25,
            //             fontFamily: 'Comic Sans MS'),
            //       )
            //     ],
            //   ),
            // ),

            
            if(islight==true)
            Positioned(
              top: MediaQuery.of(context).size.height / 2 - 140,
              right: 150,
              child: Column(
                children: [
                  Container(
                    height: SetIconSize=="small"?90:SetIconSize=="medium"?150:220,
                    width: SetIconSize=="small"?30:SetIconSize=="medium"?50:90,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white,width: 2),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 5,),
                        Container(
                        height: SetIconSize=="small"?20:SetIconSize=="medium"?40:60,
                        width:  SetIconSize=="small"?20:SetIconSize=="medium"?40:60,
                        decoration: BoxDecoration(
                        border: Border.all(width:2),
                        color: light=="red"&&redcolor=="red"?Colors.red:light=="red"&&redcolor=="blue"?const Color.fromARGB(255, 4, 140, 252):
                        Colors.white,
                        shape: BoxShape.circle
                        ),       
                        ),
                        SizedBox(height: 5,),
                        Container(
                        height:  SetIconSize=="small"?20:SetIconSize=="medium"?40:60,
                        width:  SetIconSize=="small"?20:SetIconSize=="medium"?40:60,
                        decoration: BoxDecoration(
                        border: Border.all(width:2),
                        color: light=="yellow"&&yellowcolor=="yellow"?const Color.fromARGB(255, 236, 216, 29):light=="yellow"&&yellowcolor=="white"?Colors.white:
                        Colors.white,
                        shape: BoxShape.circle
                        ),       
                        ),SizedBox(height: 5,),
                        Container(
                        height:  SetIconSize=="small"?20:SetIconSize=="medium"?40:60,
                        width:  SetIconSize=="small"?20:SetIconSize=="medium"?40:60,
                        decoration: BoxDecoration(
                        border: Border.all(width:2),
                        color: light=="green"&&greencolor=="green"?const Color.fromARGB(255, 10, 252, 18):light=="green"&&greencolor=="yellow"?const Color.fromARGB(255, 255, 231, 18):
                        Colors.white,
                        shape: BoxShape.circle
                        ),       
                        ),
                        
                       
                      ],
                    ),

                  ),
                  SizedBox(height: 20,),
                        Text(lightText,style: TextStyle(color: Colors.white,fontSize:
                        SetIconSize=="small"?30:SetIconSize=="medium"?50:80),)
                ],
              )
              ),
           
            
            // Speaker Icon
            // Positioned(
            //   top: 40,
            //   right: 40,
            //   child: const Icon(Icons.volume_up, size: 40, color: Colors.white),
            // ),
          ],
        ),
      ),
    );
  }
}
