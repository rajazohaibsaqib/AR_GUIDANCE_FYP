import 'package:flutter/material.dart';

class Notify extends StatefulWidget {
  const Notify({super.key});

  @override
  State<Notify> createState() => _NotifyState();
}

class _NotifyState extends State<Notify> { 
  List<Map<String, dynamic>> notifications = [
    {
      "title": "Password Reset Successful!",
      "description": "Your password was successfully updated on Tuesday 29 Sep,2024",
      "isRead": false
    },
    {
      "title": "You changed left view thresh value",
      "description": "You can change it anytime in settings",
      "isRead": false
    },
    {
      "title": "New Update Available",
      "description": "New settings for color-blind mode\nUpdate your app",
      "isRead": false
    },
  ];
  @override
  Widget build(BuildContext context) {
    final screenWidth=MediaQuery.of(context).size.width;
    final screenHeight=MediaQuery.of(context).size.height;
    return  Container(
        color: const Color.fromARGB(255, 1, 31, 87),
        height: screenHeight,
        width: screenWidth,
        child:Padding(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: ListView.builder(
            padding: EdgeInsets.all(20.0),
            itemCount: notifications.length,
            itemBuilder: (context,index){
              var noti=notifications[index];
              return Container(
                margin: EdgeInsets.only(bottom: 15), // Space between notification items
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 12), // Inner padding
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(noti["title"],style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),),
                    Text(noti["description"],style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),
                    SizedBox(height: 5,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                         padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4), // Smaller padding
                          minimumSize: Size(60, 30), 
                        ),
                        onPressed: (){
                          //remove notification from list or hide logic
                        }, child:Text("Dismiss",style: TextStyle(fontSize: 12,color: Colors.white),) ),
                        SizedBox(width: 5,),
                        
                        ElevatedButton(
                         style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4), // Smaller padding
                          minimumSize: Size(60, 30), 
                        ),
                        onPressed: (){
                          //apply logic of mark as read 
                        }, child:Text("Mark as Read",style: TextStyle(fontSize: 12,color: Colors.white),)),
                  
                      ],
                    )
                  
                  ],
                ),
              );
            }),
        )              
                
    );
  }
}