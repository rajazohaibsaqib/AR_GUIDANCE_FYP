import 'dart:convert';

import 'package:ar_guidance_fyp/Global/Global.dart';
import 'package:ar_guidance_fyp/Services/api.dart';
import 'package:flutter/material.dart';

class PasswordChange extends StatefulWidget {
  const PasswordChange({super.key});

  @override
  State<PasswordChange> createState() => _PasswordChangeState();
}

class _PasswordChangeState extends State<PasswordChange> {
   void _showSnackMessage(String message,Color color){
    ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content:Text(message,style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),),
                  duration: Duration(seconds: 3),
                  backgroundColor:color,
                  showCloseIcon: true,
                  closeIconColor: Colors.black,
                  )
    );
  }
  bool showpass=false,showcurrentpass=false;
  final _formkey=GlobalKey<FormState>();
  final _currentpasswordController=TextEditingController();
  final _newPasswordController=TextEditingController();
  final _confrimNewPasswordController=TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    final screenWidth=MediaQuery.of(context).size.width;
    final screenHeight=MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
      leading: TextButton.icon(onPressed:(){
       Navigator.pop(context); //back to account Screen // Error Change this later
      },label: Icon(Icons.arrow_back,color: Colors.white,)),
      centerTitle: true,backgroundColor: const Color.fromARGB(255, 1, 31, 87),title: Text("Change Password",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
      ),
      body: Container(
        color: const Color.fromARGB(255, 1, 31, 87),
        height: screenHeight,
        width: screenWidth,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              key: _formkey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height:40,),
                  Text("Enter Current Password",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 15)),
                  SizedBox(height: 10,),
                  SizedBox(
                    width:screenWidth-60,
                    child: TextFormField(
                      controller: _currentpasswordController,
                      validator: (value){
                        if(value!.isEmpty){
                          return "Please Enter Current Password";
                        }
                        return null;
                      },
                      obscureText: showcurrentpass,
                      obscuringCharacter: '*',
                      decoration: InputDecoration(
                        suffixIcon: TextButton.icon(onPressed: (){
                          showcurrentpass=!showcurrentpass;
                          setState(() {
                          });
                        },label:Icon(showcurrentpass?Icons.visibility_rounded:Icons.visibility_off_rounded,color: Colors.black)),
                        hintText: "  Enter Current Password",
                        hintStyle: TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(40),
                      )
                      ),
                    ),
                  ),
                  SizedBox(height: 30,),
                  Text("Enter New Password",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 15)),
                  SizedBox(height: 10,),
                  SizedBox(
                    width:screenWidth-60,
                    child: TextFormField(
                      controller: _newPasswordController,
                      validator: (value){
                        if(value!.isEmpty){
                          return "Please Enter New Password";
                        }else if(value!=_confrimNewPasswordController.text){
                          return "Password Donot Match";
                        }
                        return null;
                      },
                      obscureText: showpass,
                      obscuringCharacter: "*",
                      decoration: InputDecoration(
                        suffixIcon: TextButton.icon(onPressed: (){
                          showpass=!showpass;
                          setState(() {
                          });
                        },label:  Icon(showpass?Icons.visibility_rounded:Icons.visibility_off_rounded,color: Colors.black)),
                        hintText: "  Enter New Password",
                        hintStyle: TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(40),
                 )
                      ),
                    ),
                  ),
                  SizedBox(height: 30,),
                  Text("Confirm New Password",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 15),),
                  SizedBox(height: 10,),
                  SizedBox(
                
                    width:screenWidth-60,
                    child: TextFormField(
                      controller: _confrimNewPasswordController,
                      validator: (value){
                        if(value!.isEmpty){
                          return "Please Enter New Password";
                        }else if(value!=_newPasswordController.text){
                          return "Password Donot match";
                        }
                        return null;
                      },
                      obscureText: showpass,
                      obscuringCharacter: "*",
                      decoration: InputDecoration(
                        suffixIcon: TextButton.icon(onPressed: (){
                          showpass=!showpass;
                          setState(() {
                          });
                        },label: Icon(showpass?Icons.visibility_rounded:Icons.visibility_off_rounded,color: Colors.black)),
                        hintText: "  Confrim New Password",
                        hintStyle: TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(40),
                       )
                      ),
                    ),
                  ),
                  SizedBox(height: 40,),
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
                    onPressed: ()async{
                      if(_formkey.currentState!.validate()){
                        var response=await API().changePassword({"user_id":currentUser,
                        "new_password":_newPasswordController.text,"current_password":_currentpasswordController.text});
                        if(response.statusCode==200){
                          var result=jsonDecode(response.body);
                        _showSnackMessage(result["message"],const Color.fromARGB(255, 7, 192, 14));
                      }else if(response.statusCode==402){
                          var result=jsonDecode(response.body);
                        _showSnackMessage(result["Error"],const Color.fromARGB(255, 151, 4, 4));
                      }else
                      {
                       _showSnackMessage("Server Error Try Again Later!",const Color.fromARGB(255, 180, 9, 9)); 
                      }
                      }
                    }, child:Text("Change",style: TextStyle(fontSize: 15,color: Colors.black,fontWeight: FontWeight.bold),)),
                  ),
                 
                        
                ],
              ),
            ),
          ),
        ),
        
      ),
    );
 
  }
}