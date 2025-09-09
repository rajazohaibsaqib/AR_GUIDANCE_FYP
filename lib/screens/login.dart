import 'package:ar_guidance_fyp/Global/Global.dart';
import 'package:ar_guidance_fyp/Services/api.dart';
import 'package:ar_guidance_fyp/screens/Home.dart';
import 'package:ar_guidance_fyp/screens/ResetPassword.dart';
import 'package:ar_guidance_fyp/screens/signup.dart';
import 'package:ar_guidance_fyp/screens/userprefQ.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formkey=GlobalKey<FormState>();
  bool showpass=true;
  String? email,passowrd;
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
  @override
  Widget build(BuildContext context) {
    final screenWidth=MediaQuery.of(context).size.width;
    final screenHeight=MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(centerTitle: true,backgroundColor: const Color.fromARGB(255, 1, 31, 87),title: Text("AR Guidance App",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
      ),
      body: Container(
        color: const Color.fromARGB(255, 1, 31, 87),
        height: screenHeight,
        width: screenWidth,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Form(
              key: _formkey,
              child: Column(
                children: [
                  SizedBox(
                    height:screenWidth-200,
                    width: screenWidth-60,
                    child: Image.asset('assets/images/login.png',fit: BoxFit.fill),
                  ),
                  SizedBox(height: 15,),
                  ListTile(leading: Text("E-mail",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 15),),),
                  SizedBox(
                    width:screenWidth-60,
                    child: TextFormField(
                      validator: (value){
                        if(value!.isEmpty){
                          return "Please enter Email";
                        }
                        //also check Email using RE later
                        return null;
                      },
                      onSaved: (value){
                        email=value;
                      },
                      decoration: InputDecoration(    
                        errorStyle: TextStyle(fontWeight: FontWeight.bold,fontSize: 14),
                        suffixIcon: TextButton.icon(onPressed: (){},label: Icon(Icons.email,color: Colors.black)),
                        hintText: "  Enter your Email",
                        hintStyle: TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(40),
                        borderSide: BorderSide(width: 2))
                      ),
                    ),
                  ),
                  SizedBox(height: 20,),
                  ListTile(leading: Text("Password",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 15),),),
                  SizedBox(
                    width:screenWidth-60,
                    child: TextFormField(
                      validator: (value){
                        if(value!.isEmpty){
                          return "Please Enter Your Password";
                        }
                        return null;
                      },
                      onSaved: (value){
                        passowrd=value;
                      },
                      obscuringCharacter: "*",
                      obscureText: showpass,
                      decoration: InputDecoration(
                        errorStyle: TextStyle(fontWeight: FontWeight.bold,fontSize: 14),
                        suffixIcon: TextButton.icon(onPressed: (){
                          showpass=!showpass;
                          setState(() {
                          });
                        },label: Icon(showpass?Icons.visibility_rounded:Icons.visibility_off_rounded,color: Colors.black)),
                        hintText: "  Enter your Password",
                        hintStyle: TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(40),
                        borderSide: BorderSide(width: 2))
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),
                  Row(
                    children: [
                      SizedBox(width: 10,),
                      Checkbox(
                      checkColor: Colors.black,
                      fillColor: WidgetStatePropertyAll(Colors.white),
                      value:rememberme,
                      onChanged:(value){
                      rememberme=value!;
                        setState(() {
                        });
                      }),
                      Text("Remember Me",style: TextStyle(color: Colors.white),),
                      Spacer(),
                      TextButton(onPressed: (){
                        Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=> Resetpassword()));
                      }, child:Text("Forget Password?",style: TextStyle(color: Colors.white)))
                    ],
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
                        _formkey.currentState!.save();
                        
                        var  code=await API().login(email!.trim(), passowrd!.trim());
                        if(code==200){
                          final  prefs=await SharedPreferences.getInstance();
                          if(rememberme==true){
                          await prefs.setInt("isRemember",currentUser);
                          }else{
                            await prefs.setInt("isRemember",-1);
                          }
                           var pcode=await API().getUserPreferences();
                           if(pcode==200){
                       
                            Navigator.pushAndRemoveUntil(
                                            context,
                                            MaterialPageRoute(builder: (context) => const Home()),
                                            (Route<dynamic> route) => false,  // Remove all previous routes
                                          );

                           }else{
                            Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(builder: (context) => const Userprefq1()),
                                  (Route<dynamic> route) => false,  // Remove all previous routes
                                );

                           }
                        }else if(code==401){
                            // ignore: use_build_context_synchronously
                            _showAlertMessgae(context,"Invalid Email or Password!");
                        }else{
                          // ignore: use_build_context_synchronously
                          _showAlertMessgae(context,"Internal Server Error Try Again Later");
                        }

                      }
                    }, child:Text("Login",style: TextStyle(fontSize: 15,color: Colors.black,fontWeight: FontWeight.bold),)),
                  ),
                  SizedBox(height: 25,),
                  Row(
                    children: [
                      SizedBox(width: 70,),
                      Text("Don't have a account?",style: TextStyle(color: Colors.white,fontSize: 12),),
                      TextButton(onPressed: (){
                        Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=> Signup()));
                      }, child:Text("Sign Up",style: TextStyle(
                      height: 0,
                      decorationColor: const Color.fromARGB(255, 219, 181, 65),
                      decorationThickness: 2,decoration: TextDecoration.underline,fontSize: 12,color: const Color.fromARGB(255, 219, 181, 65)),))
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
        
      ),
    );
  }
}