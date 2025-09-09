import 'package:ar_guidance_fyp/Global/Global.dart';
import 'package:ar_guidance_fyp/Model/userPreferences.dart';
import 'package:ar_guidance_fyp/Services/api.dart';
import 'package:flutter/material.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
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
  final perithreshvalueController=TextEditingController(text:perithreshvalue);
  final distancethreshvalueController=TextEditingController(text:distancethreshvalue);
  bool red=redcolor=="red"?false:true;
  bool yellow=yellowcolor=="yellow"?false:true;
  bool green=greencolor=="green"?false:true;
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
              SizedBox(height: 25,),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white                
                ),
                child: 
                ListTile(
                  title: Text("Do you have Peripheral vision problem?",style: TextStyle(fontSize: 13,fontWeight: FontWeight.bold),),
                  trailing:Container(
                    padding: EdgeInsets.symmetric(horizontal: 14),
                    height: 35,
                    width: 90,
                    decoration: BoxDecoration(
                    border: Border.all(width: 2,color: Colors.black ),
                    borderRadius: BorderRadius.circular(8)
                    ),
                    child: DropdownButton(
                      underline: SizedBox.shrink(),
                      isExpanded: true,
                      icon: Padding(
                        padding: const EdgeInsets.only(left: 4),
                        child: Icon(Icons.arrow_drop_down_circle_outlined,color: Colors.black,),
                      ),
                      value:selectedpvp,
                      items: const [
                      DropdownMenuItem(value: "Yes",child: Text("Yes")),
                      DropdownMenuItem(value:"No",child: Text("No")),
                    ], onChanged:(value){
                      setState(() {
                        selectedpvp=value;
                      });
                    }),
                  ),
                )
              ),
              SizedBox(height: 25),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white
                
                ),
                child: 
                ListTile(
                  title: Text("Set Peripheral threshold value(in meter)",style: TextStyle(fontSize: 13,fontWeight: FontWeight.bold),),
                  trailing:Container(
                    alignment: Alignment.center,
                    height: 35,
                    width: 90,
                    decoration: BoxDecoration(
                    border: Border.all(width: 2,color: Colors.black ),
                    borderRadius: BorderRadius.circular(8)
                    ),
                    child: Center(
                      child: TextFormField( 
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold,fontSize:14),
                     controller: perithreshvalueController,
                     onEditingComplete:(){
                      if(perithreshvalueController.text.trim().isEmpty){
                        perithreshvalueController.text=perithreshvalue!;
                      }else{
                      //Change the Initial value if need.
                      perithreshvalue= perithreshvalueController.text;
                      }
                      setState(() {
                        
                      });
                     },
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.zero,
                        isDense: true,
                        border: InputBorder.none,
                        filled: true,
                        fillColor: Colors.white,
                      ),          
                      ),
                    ),
                  ),
                )
              ),
              SizedBox(height: 25),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white
                
                ),
                child: 
                ListTile(
                  title: Text("Do you have Distance vision problem?",style: TextStyle(fontSize: 13,fontWeight: FontWeight.bold),),
                  trailing:Container(
                    padding: EdgeInsets.symmetric(horizontal: 14),
                    height: 35,
                    width: 90,
                    decoration: BoxDecoration(
                    border: Border.all(width: 2,color: Colors.black ),
                    borderRadius: BorderRadius.circular(8)
                    ),
                    child: DropdownButton(
                      isExpanded: true,
                      underline: SizedBox.shrink(),
                      icon: Padding(
                        padding: const EdgeInsets.only(left: 4),
                        child: Icon(Icons.arrow_drop_down_circle_outlined,color: Colors.black,),
                      ),
                      value:selecteddvp,
                      items: const [
                      DropdownMenuItem(value: "Yes",child: Text("Yes")),
                      DropdownMenuItem(value:"No",child: Text("No")),
                    ], onChanged:(value){
                      setState(() {
                        selecteddvp=value;
                      });
                    }),
                  ),
                )
              ),
              SizedBox(height: 25),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white
                ),
                child: 
                ListTile(
                  title: Text("Set Distance threshold value(in meter)",style: TextStyle(fontSize: 13,fontWeight: FontWeight.bold),),
                  trailing:Container(
                    alignment: Alignment.center,
                    height: 35,
                    width: 90,
                    decoration: BoxDecoration(
                    border: Border.all(width: 2,color: Colors.black ),
                    borderRadius: BorderRadius.circular(8)
                    ),
                    child: TextFormField( 
                    
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold,fontSize:14),
                    controller: distancethreshvalueController,
                    keyboardType: TextInputType.number,
                    onEditingComplete:(){
                    if(distancethreshvalueController.text.trim().isEmpty){
                      distancethreshvalueController.text=distancethreshvalue!;
                    }else{
                    //Change the Initial value if need.
                      distancethreshvalue= distancethreshvalueController.text;
                    }
                    setState(() {
                      
                    });
                                         },
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                      border: InputBorder.none,
                      filled: true,
                      fillColor: Colors.white,
                    ),          
                    ),
                  ),
                )
              ),
              SizedBox(height: 30),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white
                
                ),
                child: 
                ListTile(
                  title: Text("Are you Color Blind?",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
                  trailing:Container(
                    padding: EdgeInsets.symmetric(horizontal: 14),
                    height: 35,
                    width: 90,
                    decoration: BoxDecoration(
                    border: Border.all(width: 2,color: Colors.black ),
                    borderRadius: BorderRadius.circular(8)
                    ),
                    child: DropdownButton(
                      isExpanded: true,
                      underline: SizedBox.shrink(),
                      icon: Padding(
                        padding: const EdgeInsets.only(left: 4),
                        child: Icon(Icons.arrow_drop_down_circle_outlined,color: Colors.black,),
                      ),
                      value:selectedcv,
                      items: const [
                      DropdownMenuItem(value: "Yes",child: Text("Yes")),
                      DropdownMenuItem(value:"No",child: Text("No")),
                    ], onChanged:(value){
                      setState(() {
                        selectedcv=value;
                      });
                    }),
                  ),
                )
              ),
              SizedBox(height: 25),
              // Size of text/icon
               Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white
                
                ),
                child: 
                ListTile(
                  title: Text("Adjust the size of icon/text.",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
                  trailing:Container(
                    padding: EdgeInsets.symmetric(horizontal: 14),
                    height: 35,
                    width: 120,
                    decoration: BoxDecoration(
                    border: Border.all(width: 2,color: Colors.black ),
                    borderRadius: BorderRadius.circular(8)
                    ),
                    child: DropdownButton(
                      isExpanded: true,
                      underline: SizedBox.shrink(),
                      icon: Padding(
                        padding: const EdgeInsets.only(left: 4),
                        child: Icon(Icons.arrow_drop_down_circle_outlined,color: Colors.black,),
                      ),
                      value:SetIconSize,
                      items: const [
                      DropdownMenuItem(value: "small",child: Text("small")),
                      DropdownMenuItem(value:"medium",child: Text("medium")),
                      DropdownMenuItem(value:"large",child: Text("large")),
                    ], onChanged:(value){
                      SetIconSize=value;
                      setState(() {
                        
                      });
                    }),
                  ),
                )
              ),
              SizedBox(height: 25),
              // volumn of voice
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white
                
                ),
                child: 
                ListTile(
                  title: Text("Adjust the volumn of voice.",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
                  trailing:Container(
                    padding: EdgeInsets.symmetric(horizontal: 14),
                    height: 35,
                    width: 120,
                    decoration: BoxDecoration(
                    border: Border.all(width: 2,color: Colors.black ),
                    borderRadius: BorderRadius.circular(8)
                    ),
                    child: DropdownButton(
                      isExpanded: true,
                      underline: SizedBox.shrink(),
                      icon: Padding(
                        padding: const EdgeInsets.only(left: 4),
                        child: Icon(Icons.arrow_drop_down_circle_outlined,color: Colors.black,),
                      ),
                      value:volumnofvoice,
                      items: const [
                      DropdownMenuItem(value: "low",child: Text("low")),
                      DropdownMenuItem(value:"medium",child: Text("medium")),
                      DropdownMenuItem(value:"high",child: Text("high")),
                    ], onChanged:(value){
                      volumnofvoice=value;
                      setState(() {
                        
                      });
                    }),
                  ),
                )
              ),
              SizedBox(height: 25),
              // change color from red to blue.
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white
                
                ),
                child: 
                ListTile(
                  title: Text("Swap Red color with Blue.",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
                  trailing:Container(
                    padding: EdgeInsets.symmetric(horizontal: 14),
                    height: 35,
                    width: 70,
                    decoration: BoxDecoration(
                    border: Border.all(width: 2,color: Colors.black ),
                    borderRadius: BorderRadius.circular(8)
                    ),
                    child: Checkbox(value:red, onChanged:(value){
                      red=value!;
                      if(value!){
                          redcolor="blue";
                      }else{
                        redcolor="red";
                      }
                      setState(() {
                      });

                    })
                  ),
                )
              ),
              SizedBox(height: 25),
              // change color from Yellow to white.
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white
                
                ),
                child: 
                ListTile(
                  title: Text("Swap Yellow color with White.",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
                  trailing:Container(
                    padding: EdgeInsets.symmetric(horizontal: 14),
                    height: 35,
                    width: 70,
                    decoration: BoxDecoration(
                    border: Border.all(width: 2,color: Colors.black ),
                    borderRadius: BorderRadius.circular(8)
                    ),
                    child: Checkbox(value:yellow, onChanged:(value){
                      yellow=value!;
                      if(value!){
                          yellowcolor="white";
                      }else{
                        yellowcolor="yellow";
                      }
                      setState(() {
                      });

                    })
                  ),
                )
              ),
              SizedBox(height: 25),
              // change color from Green to Yellow.
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white
                
                ),
                child: 
                ListTile(
                  title: Text("Swap Green color with Yellow.",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
                  trailing:Container(
                    padding: EdgeInsets.symmetric(horizontal: 14),
                    height: 35,
                    width: 70,
                    decoration: BoxDecoration(
                    border: Border.all(width: 2,color: Colors.black ),
                    borderRadius: BorderRadius.circular(8)
                    ),
                    child: Checkbox(value:green, onChanged:(value){
                      green=value!;
                      if(value!){
                        greencolor="yellow";
                      }else{
                        greencolor="green";
                      }
                      setState(() {
                      });

                    })
                  ),
                )
              ),
              SizedBox(height: 25),
              SizedBox(
                width:screenWidth-80,
                child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                   shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(40),
                        ),
                  backgroundColor:const Color.fromARGB(218, 192, 163, 1)
                ),
                onPressed: ()async{
                if((double.parse(perithreshvalueController.text)<10&&double.parse(distancethreshvalueController.text)<10)||(double.parse(perithreshvalueController.text)>100&&double.parse(distancethreshvalueController.text)>100)){
                  _showSnackMessage("Peripheral Threshold Range(10-100)\nDistance Threshold Range(10-200)",const Color.fromARGB(255, 189, 33, 22));
                }else if(double.parse(perithreshvalueController.text)<10||double.parse(perithreshvalueController.text)>100){
                _showSnackMessage("Peripheral Threshold Range(10-100))",const Color.fromARGB(255, 189, 33, 22));
                }else if(double.parse(distancethreshvalueController.text)<10||double.parse(distancethreshvalueController.text)>100){
                   _showSnackMessage("Distance Threshold Range(10-200)",const Color.fromARGB(255, 189, 33, 22));
                }else{
                  int code=await API().updatePreferences(
                    Userpreferences(user_id:currentUser, 
                    color_status:selectedcv=="Yes"?true:false, distance_status:selecteddvp=="Yes"?true:false, 
                    distance_threshold:double.parse(distancethreshvalueController.text),
                     peripheral_status: selectedpvp=="Yes"?true:false, 
                     peripheral_threshold:double.parse(perithreshvalueController.text),
                     redc:redcolor!,yellowc: yellowcolor!,greenc: greencolor!,
                     volume_intensity: volumnofvoice!,text_size: SetIconSize!
                     )
                  );
                  if(code==200){
                   _showSnackMessage("Changes Save Successfully",const Color.fromARGB(255, 31, 172, 18));
                  }else{
                     _showSnackMessage("Error In Saving",const Color.fromARGB(255, 172, 18, 18));
                  }
                }
                }, child:Text("Save Changes",style: TextStyle(fontSize: 15,color: Colors.black,fontWeight: FontWeight.bold),)),
              ),
            ],
            ),
          ),
        ),
        
      );
 
  }
}