import 'package:ar_guidance_fyp/Model/userlog.dart';


late int currentUser;
bool rememberme=true;
  // default-Preferences
String? selectedpvp="Yes"; // peripheral
String? selecteddvp="Yes";  // distance 
String? selectedcv="Yes";   //color vision
  // defaults-Threashholds
String? perithreshvalue="10";
String? distancethreshvalue="10";
String? SetIconSize="medium";
String? volumnofvoice="medium";
String? redcolor="red";
String? yellowcolor="yellow";
String? greencolor="green";
void resetvalues(){
  selectedcv="Yes";
  selecteddvp="Yes";
  selectedpvp="Yes";
  perithreshvalue="10";
  distancethreshvalue="10";
}
 
void saveCurrentUser(int user){
  currentUser=user;
  //print("ID SAve----------------------------------- ");
}
List<Userlog> logs=[];
List<Userlog> HUDdata=[];
List<Userlog> filteredLogs = [];















