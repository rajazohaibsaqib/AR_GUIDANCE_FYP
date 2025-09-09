import 'package:ar_guidance_fyp/Global/Global.dart';
import 'package:ar_guidance_fyp/Model/userPreferences.dart';
import 'package:ar_guidance_fyp/Services/api.dart';
import 'package:ar_guidance_fyp/screens/Home.dart';
import 'package:flutter/material.dart';

class Userprefq1 extends StatefulWidget {
  const Userprefq1({super.key});

  @override
  State<Userprefq1> createState() => _Userprefq1State();
}

class _Userprefq1State extends State<Userprefq1> {
  void _showAlertMessgae(BuildContext context,String message){
    showDialog(context: context, builder:(context){
      return AlertDialog(
        title: Text("Alert!"),
        content: Text(message),
        actions: [
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child:Text("OK"))
        ],
      );
    });
  }

  List<String> userPrefQuestions=["Are You Color Blind?","Do you have Distance Vision Problem?","Do you have Peripheral Vision Problem?"];
  int _currentIndex=0;
  @override
  Widget build(BuildContext context) {
    final screenWidth=MediaQuery.of(context).size.width;
    final screenHeight=MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
      centerTitle: true,backgroundColor: const Color.fromARGB(255, 1, 31, 87),title: Text("AR Guidance App",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
      ),
      body: Container(
        color: const Color.fromARGB(255, 1, 31, 87),
        height: screenHeight,
        width: screenWidth,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: screenWidth-200,),
                Text(userPrefQuestions[_currentIndex],style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20)),
                SizedBox(height: 25,),
                SizedBox(
                  width:screenWidth-60,
                  child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16),
                     shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(40),
                          ),
                    backgroundColor:const Color.fromARGB(255, 192, 173, 149)
                  ),
                  onPressed: () async {
                    // perform all other validations later
                      if(_currentIndex<userPrefQuestions.length-1){
                         if(_currentIndex==0){
                          selectedcv="Yes";
                         } 
                         if(_currentIndex==1){
                          selecteddvp="Yes";
                         }
                        _currentIndex=_currentIndex+1;
                      }else{
                        selectedpvp="Yes";
                        var prefs=Userpreferences(user_id:currentUser,
                         color_status:selectedcv=="Yes"?true:false,
                          distance_status: selecteddvp=="Yes"?true:false, 
                          distance_threshold:double.parse(distancethreshvalue!),
                          peripheral_status: selectedpvp=="Yes"?true:false,
                          peripheral_threshold:double.parse(perithreshvalue!),
                          redc:redcolor!,yellowc: yellowcolor!,greenc: greencolor!
                          ,volume_intensity: volumnofvoice!,text_size:SetIconSize!);
                          int code=await API().savePreferences(prefs);
                          if(code==200){    
                             Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=> const Home()));
                          }else{
                            _showAlertMessgae(context,"Server Error Preference Not Save!");
                          }
                      }
                      setState(() {
                        
                      });
                  }, child:Text("YES",style: TextStyle(fontSize: 15,color: Colors.black,fontWeight: FontWeight.bold),)),
                ),
                SizedBox(height: 30,),
                SizedBox(
                  width:screenWidth-60,
                  child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16),
                     shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(40),
                          ),
                    backgroundColor:const Color.fromARGB(255, 192, 173, 149)
                  ),
                  onPressed: (){
                  setState(() async {
                      //Must store/save Preference of user later
                      if(_currentIndex<userPrefQuestions.length-1){ 
                        if(_currentIndex==0){
                          selectedcv="No";
                         } 
                         if(_currentIndex==1){
                          selecteddvp="No";
                         }
                        _currentIndex=_currentIndex+1;
                      }else{
                          selectedpvp="No";
                          var prefs=Userpreferences(user_id:currentUser,
                          color_status:selectedcv=="Yes"?true:false,
                          distance_status: selecteddvp=="Yes"?true:false, 
                          distance_threshold:double.parse(distancethreshvalue!),
                          peripheral_status: selectedpvp=="Yes"?true:false,
                          peripheral_threshold:double.parse(perithreshvalue!),
                           redc:"red",yellowc:"yellow",greenc:"green",
                           volume_intensity: "medium",text_size:"medium"
                           );
                          int code=await API().savePreferences(prefs);
                          if(code==200){    
                             // ignore: use_build_context_synchronously
                             Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=> const Home()));
                          }else{
                            // ignore: use_build_context_synchronously
                            _showAlertMessgae(context,"Server Error Preference Not Save!");
                          }
                        
                      }
                    });
                  }, child:Text("NO",style: TextStyle(fontSize: 15,color: Colors.black,fontWeight: FontWeight.bold),)),
                ),
              ],
            )
        ),
      ),
    );
  }
}