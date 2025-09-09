import 'package:ar_guidance_fyp/Global/Global.dart';
import 'package:ar_guidance_fyp/Services/api.dart';
import 'package:ar_guidance_fyp/screens/changepassowrd.dart';
import 'package:ar_guidance_fyp/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {
 
  void _showAlertMessgae(BuildContext context){
    showDialog(context: context, builder:(context){
      return  AlertDialog(
        title: Text("Alert!"),
        content: Text("Are You Sure!"),
        actions: [
          TextButton(onPressed: () async {
          int code=await API().logOut(currentUser);
          if(code==200){
           // ignore: use_build_context_synchronously
           final prefs=await SharedPreferences.getInstance();
           await prefs.setInt("isRemember",-1);
          resetvalues(); // reset the values of user preferences to default.
           // ignore: use_build_context_synchronously
           Navigator.pushAndRemoveUntil(
          context,
      MaterialPageRoute(builder: (context) => const Login()),
            (Route<dynamic> route) => false,
            );      
          }
          }, child:Text("Yes")),
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child:Text("No")),
          
        ],
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    final screenWidth=MediaQuery.of(context).size.width;
    final screenHeight=MediaQuery.of(context).size.height;
    return  Container(
        color: const Color.fromARGB(255, 1, 31, 87),
        height: screenHeight,
        width: screenWidth,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
              const SizedBox(height: 10,),
              CircleAvatar(
                radius: 100,
                child: Image.asset('assets/images/profile.png',fit: BoxFit.fill,),
              ),
              SizedBox(height: 60,),
              TextButton(
              iconAlignment: IconAlignment.start,
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(10)),
                backgroundColor: Colors.white,
                fixedSize: Size(250, 40)
              ),
              onPressed:(){
               Navigator.push(context,MaterialPageRoute(builder: (context)=> PasswordChange()));
              },child:Row(
                children: const [
                  Icon(Icons.key,color: Colors.black,size: 24,),
                  SizedBox(width: 7,),
                  Text("Change Password",style: TextStyle(fontSize: 16,color: Colors.black,fontWeight: FontWeight.bold),),
                ],
              )),
              SizedBox(height: 20,),
              TextButton(
              iconAlignment: IconAlignment.start,
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(10)),
                backgroundColor: Colors.white,
                fixedSize: Size(250, 40)
              ),
              onPressed:(){
                _showAlertMessgae(context);
                
              },child:Row(
                children: const [
                  Icon(Icons.logout,color: Colors.black,size: 24,),
                  SizedBox(width: 7,),
                  Text("Log Out",style: TextStyle(fontSize: 16,color: Colors.black,fontWeight: FontWeight.bold),),
                ],
              )),
                            

            ],
            ),
          ),
        ),
        
      );
  }
}