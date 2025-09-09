import 'package:ar_guidance_fyp/screens/login.dart';
import 'package:flutter/material.dart';

class ResetSuccessful extends StatefulWidget {
  const ResetSuccessful({super.key});

  @override
  State<ResetSuccessful> createState() => _ResetSuccessfulState();
}

class _ResetSuccessfulState extends State<ResetSuccessful> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showSnackbar();
    });
  }

  void _showSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Password sent to your mail', style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 20)),
        backgroundColor: const Color.fromARGB(255, 8, 233, 16),
        duration: Duration(seconds: 5),
        showCloseIcon: true,
        closeIconColor: Colors.black,
      ),
    );
  }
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
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20,),
              SizedBox(
                height:screenWidth-70,
                width: screenWidth-100,
                child: Image.asset('assets/images/resetSuccess.png',fit: BoxFit.fill),
              ),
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
                onPressed: (){
                Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=> Login()));

                }, child:Text("Back to Login Page",style: TextStyle(fontSize: 18,color: Colors.black,fontWeight: FontWeight.bold),)),
              ),

            ],
          ),
        ),
        
      ),
    );
  }
}