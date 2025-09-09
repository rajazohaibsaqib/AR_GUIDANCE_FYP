import 'package:ar_guidance_fyp/Services/api.dart';
import 'package:ar_guidance_fyp/screens/ResetpasswordSuccessfull.dart';
import 'package:ar_guidance_fyp/screens/login.dart';
import 'package:flutter/material.dart';

class Resetpassword extends StatefulWidget {
  const Resetpassword({super.key});

  @override
  State<Resetpassword> createState() => _ResetpasswordState();
}

class _ResetpasswordState extends State<Resetpassword> {
  final _formkey=GlobalKey<FormState>();
  String? email;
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
            padding: const EdgeInsets.all(15.0),
            child: Form(
              key: _formkey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20,),
                  SizedBox(
                    height:screenWidth-100,
                    width: screenWidth-60,
                    child: Image.asset('assets/images/resetscreen.png',fit: BoxFit.fill),
                  ),
                  SizedBox(height: 20,),
                  Text("Reset Your Password",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 24)),
                  SizedBox(height: 20,),
                  Text("Enter your e-mail",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 15)),
                  SizedBox(height: 10,),
                  SizedBox(
                    width:screenWidth-60,
                    child: TextFormField(
                      onSaved: (value){
                        email=value;
                      },
                      validator: (value){
                        if(value!.isEmpty){
                          return "Please Enter E-mail";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        errorStyle: TextStyle(fontWeight: FontWeight.bold,fontSize: 14),
                        suffixIcon: TextButton.icon(onPressed: (){},label: Icon(Icons.email,color: Colors.black)),
                        hintText: "  Enter your Email",
                        hintStyle: TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(40))
                      ),
                    ),
                  ),  
                  SizedBox(height: 20,),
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
                       int code=await API().resetPassword(email!);
                       if(code==200){
                              // ignore: use_build_context_synchronously
                              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=> const ResetSuccessful()));          
                          }else if(code==400){
                              _showAlertMessgae(context,"Invalid Email!");
                        }else{
                            _showAlertMessgae(context,"Internal Server Error Try Again Later");
                        }
          
                      }
                    }, child:Text("Reset",style: TextStyle(fontSize: 15,color: Colors.black,fontWeight: FontWeight.bold),)),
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