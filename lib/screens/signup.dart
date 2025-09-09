import 'package:ar_guidance_fyp/Model/user.dart';
import 'package:ar_guidance_fyp/Services/api.dart';
import 'package:ar_guidance_fyp/screens/login.dart';
import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final _formkey=GlobalKey<FormState>();
  final  _nameController=TextEditingController();
  final _emailController=TextEditingController();
  final _passwordController=TextEditingController();
  final _conPasswordController=TextEditingController();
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
  
  bool showpass=true;
  @override
  Widget build(BuildContext context) {
    final screenWidth=MediaQuery.of(context).size.width;
    final screenHeight=MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
      leading: TextButton.icon(onPressed:(){
        Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=> Login()));
      },label: Icon(Icons.arrow_back,color: Colors.white,)),
      centerTitle: true,backgroundColor: const Color.fromARGB(255, 1, 31, 87),title: Text("AR Guidance App",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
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
                  SizedBox(height: 10,),
                  Text("Create Account Now!",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 24)),
                  SizedBox(height: 30,),
                  Text("Full Name",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 15)),
                  SizedBox(height: 10,),
                  SizedBox(
                    width:screenWidth-60,
                    child: TextFormField(
                    controller: _nameController,
                    validator: (value){
                      if(value!.isEmpty){
                        return "Please Enter your Full Name";
                      }
                      return null;
                    }, 
                    decoration: InputDecoration(
                       errorStyle: TextStyle(fontWeight: FontWeight.bold,fontSize: 12),
                        suffixIcon: TextButton.icon(onPressed: (){},label: Icon(Icons.person_pin_rounded,color: Colors.black)),
                        hintText: "  Enter your Full Name",
                        hintStyle: TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(40),
                        borderSide: BorderSide(width: 2))
                      ),
                    ),
                  ),
                  SizedBox(height: 20,),
                  Text("E-mail",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 15)),
                  SizedBox(height: 10,),
                  SizedBox(
                    width:screenWidth-60,
                    child: TextFormField(
                      controller:_emailController,
                      validator: (value){
                      if(value!.isEmpty){
                        return "Please Enter Email";
                      }
                      return null;
                    },
                      decoration: InputDecoration(
                        errorStyle: TextStyle(fontWeight: FontWeight.bold,fontSize: 12),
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
                  Text("Password",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 15),),
                  SizedBox(height: 10,),
                  SizedBox(
                    width:screenWidth-60,
                    child: TextFormField(
                      controller: _passwordController,
                      validator: (value){
                      if(value!.isEmpty){
                        return "Please Enter Password";
                      }else if(value!=_conPasswordController.text){
                        return "Password Donot Match";
                      }
                      return null;
                    },
                    obscuringCharacter: "*",
                    obscureText: showpass,
                    decoration: InputDecoration(
                    errorStyle: TextStyle(fontWeight: FontWeight.bold,fontSize: 12),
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
                  SizedBox(height: 20,),
                  Text("Confrim Password",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 15),),
                  SizedBox(height: 10,),
                  SizedBox(
                    width:screenWidth-60,
                    child: TextFormField(
                      controller: _conPasswordController,
                      validator: (value){
                      if(value!.isEmpty){
                        return "Please Enter Confrim Password";
                      }else if(value!=_passwordController.text){
                        return "Password Donot Match";
                      }
                      return null;
                    },
                    obscuringCharacter: "*",
                      obscureText: showpass,
                      decoration: InputDecoration(
                        errorStyle: TextStyle(fontWeight: FontWeight.bold,fontSize: 12),
                        suffixIcon: TextButton.icon(onPressed: (){
                          showpass=!showpass;
                          setState(() {
                          });
                        },label: Icon(showpass?Icons.visibility_rounded:Icons.visibility_off_rounded,color: Colors.black)),
                        hintText: "  Enter Confrim Password",
                        hintStyle: TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(40),
                        borderSide: BorderSide(width: 2),
                        
                        )
                      ),
                    ),
                  ),
                  SizedBox(height: 50,),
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
                      // perform all other validations later
                      if(_formkey.currentState!.validate()){
                       User user=User(fullname: _nameController.text, password: _passwordController.text, email:_emailController.text,isLogout: 0);
                       int code=await API().signup(user);
                       if(code==200){
                        _showAlertMessgae(context, "Registered Successfully");
                        Navigator.pushAndRemoveUntil(
  context,
  MaterialPageRoute(builder: (context) => const Login()),
  (Route<dynamic> route) => false,  // Remove all previous routes
);

                       }else if(code==409){                 
                        _showAlertMessgae(context, "Email Already Registarted");
                       }else{  
                        _showAlertMessgae(context, "Internal Server Error Try Again later");
                       }
                      }
                              
                    
                    }, child:Text("SignUp",style: TextStyle(fontSize: 15,color: Colors.black,fontWeight: FontWeight.bold),)),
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