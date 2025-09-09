import 'package:ar_guidance_fyp/Global/Global.dart';
import 'package:ar_guidance_fyp/Services/api.dart';
import 'package:ar_guidance_fyp/screens/userlog_detail.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Userlog extends StatefulWidget {
  const Userlog({super.key});

  @override
  State<Userlog> createState() => _UserlogState();
}

class _UserlogState extends State<Userlog> {
  /*Future<void> getData()async{
    await API().getuserLog();
    setState(() {
      
    });
  }
  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getData();
  }*/

  @override
  Widget build(BuildContext context) {
    final screenWidth=MediaQuery.of(context).size.width;
    final screenHeight=MediaQuery.of(context).size.height;

    var reversedLogs = filteredLogs.reversed.toList();
    
    return  Container(
        color: const Color.fromARGB(255, 1, 31, 87),
        height: screenHeight,
        width: screenWidth,
        child:Padding(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child:RefreshIndicator(
            onRefresh: ()async{
              await API().getuserLog();
              setState((){
                
              });
            },
            child: ListView.builder(
            itemCount: reversedLogs.length,
            itemBuilder:(context,index){
              var log=reversedLogs[index];
              return Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: const Color.fromARGB(255, 1, 31, 87)
              ),
              child: InkWell(
                onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => UserlogDetailScreen(log: log),
                  ),
                );
              },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start, 
                  children: [
                    Text("${DateFormat('dd MMM yyyy').format(log.date)} ${log.time.format(context)}",style: TextStyle(color: Colors.white),),
                    SizedBox(height: 5,),
                    Container(
                     decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(10),
                    color: Colors.white
                    ),
                    height: 100,
                    child:ListTile(
                      title: Text("Object Type:${log.detected_object}\nAlert:${log.alert}\nDistance:${log.distance.toStringAsFixed(2)} m",
                      style: TextStyle(fontWeight: FontWeight.bold,fontSize: 14),
                      ),
                      trailing:SizedBox(
                        height:140,
                        width: 80,
                        child:  Image.network(
                          fit: BoxFit.fill,
                          log.img_path,  // Full API URL
                        loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                return Center(child: CircularProgressIndicator()); // Show a loader while image is loading
                          },
                          errorBuilder: (context, error, stackTrace) {
                return Text("Failed to load image", style: TextStyle(color: Colors.red));
                          },)
                      ),
                    )
                         )
                  ],
                ),
              ),
                    
              );
            }),
          ),
          
        )              
                
    );
  }
}