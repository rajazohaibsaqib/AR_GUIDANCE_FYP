import 'dart:convert';
import 'package:ar_guidance_fyp/Global/Global.dart';
import 'package:ar_guidance_fyp/Model/user.dart';
import 'package:ar_guidance_fyp/Model/userPreferences.dart';
import 'package:ar_guidance_fyp/Model/userlog.dart';
import 'package:camera/camera.dart';
import 'package:http/http.dart' as http;
//import 'package:http_parser/http_parser.dart';  // Import for MediaType
//,contentType: MediaType('image','jpeg')
//import 'package:intl/intl.dart'; fOR DATE TIME FORMAT
class API{

static const String _baseurl="http://192.168.138.81:5000/";

//login API-1
Future<int> login(String email,String password)async{
  String url="${_baseurl}login";
  Map<String,dynamic> data={
    "email":email,
    "password":password
  };
  var response=await http.post(Uri.parse(url),
  headers: {
    'Content-Type':'application/json'
  },
  body:jsonEncode(data));
  if(response.statusCode==200){
  var result=jsonDecode(response.body);
  saveCurrentUser(result['user_id']);
  }
  return response.statusCode;
}
//Reset Password API-2
Future<int> resetPassword(String email)async{
    String url="${_baseurl}reset/password";
    var response=await http.post(Uri.parse(url),
    headers: {
      'Content-Type':'application/json'
    },
    body: jsonEncode({"email":email})
    );
    //handle body also to send password on email.
    return response.statusCode;
}
//SignUp API-3   
Future<int> signup(User user)async{
  String url="${_baseurl}signup";
  var response=await http.post(Uri.parse(url),
  headers: {
    'Content-Type':'application/json'
  },body: jsonEncode(User.toJSon(user)));
  // if(response.statusCode==200){
  // var result=jsonDecode(response.body);
  // var user=User.fromJson(result["User"]);
  // saveCurrentUser(user.user_id!);
  // }
  return response.statusCode;
}
// Save Preferneces-4
Future<int> savePreferences(Userpreferences pref)async{
  String url="${_baseurl}save/preferences";
  var response=await http.post(Uri.parse(url),headers: {
    'Content-Type':'application/json',
  },body:jsonEncode(Userpreferences.toJSon(pref)));
  return response.statusCode;
}

//Get Preferences-5
Future<int> getUserPreferences()async{
  String url="${_baseurl}get_preferences/$currentUser";
  var response=await http.get(Uri.parse(url));
  if(response.statusCode==200){
    var results=jsonDecode(response.body);
    Map<String,dynamic> preferences=results["message"];
    selectedcv=preferences["color_status"]?"Yes":"No";
    selecteddvp=preferences["distance_status"]?"Yes":"No";
    selectedpvp=preferences["peripheral_status"]?"Yes":"No";
    perithreshvalue=preferences["peripheral_threshold"].toString();
    distancethreshvalue=preferences["distance_threshold"].toString();
    volumnofvoice=preferences["volume_intensity"].toString();
    SetIconSize=preferences["text_size"].toString();
    redcolor=preferences["swap_red_blue"].toString();
    greencolor=preferences["swap_green_yellow"].toString();
    yellowcolor=preferences["swap_yellow_white"].toString();
  }
  return response.statusCode;
}
//Update Preferences-6
Future<int> updatePreferences(Userpreferences userpref)async{
  String url="$_baseurl/update/preferences/$currentUser";
  var response=await http.put(Uri.parse(url),
  headers: {
    'Content-Type':'application/json'
  },body:jsonEncode(Userpreferences.toJSon(userpref))
  );
  return response.statusCode;
}
//change Password-7
Future<http.Response> changePassword(Map<String,dynamic> newpass)async{
  String url="${_baseurl}change/password";
  var response=await http.put(Uri.parse(url),
  headers: {
    'Content-Type':'application/json'
  },body: jsonEncode(newpass)
  );
  return response;
}
//Log Out user-8
Future<int> logOut(int id) async {
  logs.clear();
  String url="${_baseurl}logout/$id";
  var response=await http.get(Uri.parse(url));
  return response.statusCode;
}
// Get User Log
Future<int> getuserLog()async{
  String url="${_baseurl}user_log/$currentUser";
  var response=await http.get(Uri.parse(url));
  if(response.statusCode==200){
    var data=jsonDecode(response.body);
    List<dynamic> records=data["message"];
  //  print("--------------------------");
  //  print(records);
    logs=records.map((item)=> Userlog.fromJson(item)).toList();
    filteredLogs=logs;
  //  print("----------------");
  //  print(logs);
  }
  
  return response.statusCode;
}
//Get HUD data
Future<int> getHUD()async{
  String url="$_baseurl/hud_log/$currentUser";
  var response=await http.get(Uri.parse(url));
  if(response.statusCode==200){
    var data=jsonDecode(response.body);
  //  List<dynamic> records=data["message"];
  //  HUDdata=records.map((item)=> Userlog.fromJson(item)).toList(); These 2 lines are for my backend
      dynamic record=data["message"];
      dynamic log=Userlog.fromJson(record);
      HUDdata.clear();
      HUDdata.add(log);
  }
  return response.statusCode;
}

//Simple Mode API
Future<dynamic> simpleModeApi(XFile imageFile,String cameraMode)async{
  var request=http.MultipartRequest('POST',
  Uri.parse("${_baseurl}frontend/frames/detection")
  );
  request.files.add(await http.MultipartFile.fromPath('file',imageFile.path));
  request.fields['user_id']=currentUser.toString(); // for main app
//  request.fields['user_id']="1"; // for camera mode screen 
  request.fields['camera_mode']=cameraMode;  //0-front 1-left 2-right
  var response=await request.send();
  if(response.statusCode==201){
      var responseBody=await response.stream.bytesToString();
      var data=jsonDecode(responseBody);
      return data;
  }
  return response.statusCode;
}

}//end of API Class
