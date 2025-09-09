import 'package:ar_guidance_fyp/Services/api.dart';
import 'package:ar_guidance_fyp/screens/ARview.dart';
import 'package:ar_guidance_fyp/screens/simpleMode_video.dart';
import 'package:ar_guidance_fyp/screens/simple_video_1.dart';
import 'package:ar_guidance_fyp/screens/account.dart';
import 'package:ar_guidance_fyp/screens/filterscreen.dart';
import 'package:ar_guidance_fyp/screens/notification.dart';
import 'package:ar_guidance_fyp/screens/setting.dart';
import 'package:ar_guidance_fyp/screens/simplemode.dart';
import 'package:ar_guidance_fyp/screens/userlog.dart';
import 'package:flutter/material.dart';
//import 'package:curved_navigation_bar/curved_navigation_bar.dart';
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Future<void> getData()async{
    await API().getUserPreferences();
    await API().getuserLog();
    setState(() {
      
    });
  }
  Widget getFilterScreen() {
  return Filterscreen(
    onApplyFilter: () {
      setState(() {
        isfilter = false;
      });
    },
  );
}
  Widget _buildIcon(int index, IconData icon, {bool isImage = false, String? asset}) {
    final isSelected = _currentIndex == index;
    return Container(
      width: 40,
      height: 30,
      decoration: BoxDecoration(
        color: isSelected ? Colors.black.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      alignment: Alignment.center,
      child: isImage
          ? Image.asset(
              asset!,
              width: 24,
              height: 24,
              color: isSelected ? Colors.black : Colors.grey,
            )
          : Icon(
              icon,
              size: 24,
              color: isSelected ? Colors.black : Colors.grey,
            ),
    );
  }
 
  int _currentIndex=0;
  bool isfilter=false;
  final List<Widget> _screens=[
  const  HomeScreen(),
  const  Setting(),
  const  Userlog(),
  const  Notify(),
  const  Account(),
  ];
  final List<String> title=["AR Guidance App","Settings","User Log","Notification","Account"];
  @override
  void initState() {
  
    super.initState();
    getData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(  
      appBar: AppBar(
      leading: _currentIndex==2&&isfilter?
      IconButton(onPressed: (){
          setState(() {
            isfilter=!isfilter;
          });
        }, icon:Icon(Icons.arrow_back_sharp,size: 30,color: Colors.white,)):
        null,
      actions: [
        if(_currentIndex==2)
        IconButton(onPressed: (){
          setState(() {
            isfilter=!isfilter;
          });
        }, icon:Icon(Icons.filter_alt_sharp,size: 30,color: Colors.white,))
      ],
      centerTitle: true,backgroundColor: const Color.fromARGB(255, 1, 31, 87),title: Text(title[_currentIndex],style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
      ),
      body:_currentIndex==2&&isfilter?getFilterScreen():_screens[_currentIndex],
      bottomNavigationBar:  BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: Colors.white,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        items: [
          BottomNavigationBarItem(
            icon: _buildIcon(0, Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: _buildIcon(1, Icons.settings),
            label: 'Settings',
          ),
          BottomNavigationBarItem(
            icon: _buildIcon(2, Icons.person, isImage: true, asset: 'assets/images/userlog.png'),
            label: 'UserLog',
          ),
          BottomNavigationBarItem(
            icon: _buildIcon(3, Icons.notifications, isImage: true, asset: 'assets/images/notification.png'),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: _buildIcon(4, Icons.person),
            label: 'Account',
          ),
        ],
      ),
      /*bottomNavigationBar: BottomNavigationBar(
          //  type: BottomNavigationBarType.fixed,
      // onTap: (index){
      //   setState(() {
      //     _currentIndex=index;
      //   });
      // },
      currentIndex: _currentIndex,
      backgroundColor: Colors.white,  
      items:[
        BottomNavigationBarItem(label: "Home",icon:IconButton(style:ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),backgroundColor:_currentIndex==0?Colors.black.withOpacity(0.6):Colors.white.withOpacity(0)),onPressed:()=>{setState(() {
          _currentIndex=0;
        })}, icon:Icon(Icons.home,size: 25,color: Colors.black,))),
        BottomNavigationBarItem(label: "Setting",icon:IconButton(style:ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),backgroundColor: _currentIndex==1?Colors.black.withOpacity(0.6):Colors.white.withOpacity(0)),onPressed:()=>{setState(() {
          _currentIndex=1;
        })}, icon:Icon(Icons.settings,size: 25,color: Colors.black,))),
        BottomNavigationBarItem(label: "Logs",icon:IconButton(style:ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),backgroundColor: _currentIndex==2?Colors.black.withOpacity(0.6):Colors.white.withOpacity(0)),onPressed:()=>{setState(() {
          _currentIndex=2;
        })}, icon:Icon(Icons.article,size: 25,color: Colors.black,))),
        BottomNavigationBarItem(label: "Notify",icon:IconButton(style:ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),backgroundColor: _currentIndex==3?Colors.black.withOpacity(0.6):Colors.white.withOpacity(0)),onPressed:()=>{
          setState(() {
            _currentIndex=3;
          })
        }, icon:Icon(Icons.notifications,size: 25,color: Colors.black,))),
        BottomNavigationBarItem(label: "profile",icon:IconButton(style:ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),backgroundColor: _currentIndex==4?Colors.black.withOpacity(0.6):Colors.white.withOpacity(0)),onPressed:()=>{setState(() {
          _currentIndex=4;
        })}, icon:Icon(Icons.person,size: 25,color: Colors.black,))),
          
      ]),*/
/*      bottomNavigationBar:CurvedNavigationBar(
      backgroundColor: const Color.fromARGB(255, 1, 31, 87),
      height: 50,
      index: _currentIndex,
      onTap: (value){
        setState(() {
          _currentIndex=value;
        });
      },
      items:const [
        Icon(Icons.home,size: 30,color: Colors.black,),
        Icon(Icons.settings,size: 30,color: Colors.black,),
        Icon(Icons.article,size: 30,color: Colors.black,),
        Icon(Icons.notifications,size: 30,color: Colors.black,),
        Icon(Icons.person,size: 30,color: Colors.black,)
      ]) ,*/
      
    );
  }
}
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
              SizedBox(height: 60,),
              Container(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(218, 192, 163, 1) ,
                  borderRadius:BorderRadius.circular(30),
                ),
                height: 150,
                width: 150,
                child: Center(child:TextButton(onPressed: (){
                Navigator.push(context,MaterialPageRoute(builder: (context)=> Simplemode()));
              // Navigator.push(context,MaterialPageRoute(builder: (context)=> SimplemodeVideo()));
                
                }, child:Text("Simple \nMode",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 24)))
                ),
              ),
              SizedBox(height: 20,),
               Container(
                decoration: BoxDecoration(
                  color: Color.fromARGB(218, 192, 163, 1) ,
                  borderRadius:BorderRadius.circular(30),
                ),
                height: 150,
                width: 150,
                child: Center(child:TextButton(
                onPressed: ()async{
                Navigator.push(context,MaterialPageRoute(builder: (context)=> Arview()));
                }, child:Text("AR \nMode",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 24))))
              
              ), 
              SizedBox(height: 20,),
               Container(
                decoration: BoxDecoration(
                  color: Color.fromARGB(218, 192, 163, 1) ,
                  borderRadius:BorderRadius.circular(30),
                ),
                height: 150,
                width: 150,
                child: Center(child:TextButton(
                onPressed: ()async{
               // Navigator.push(context,MaterialPageRoute(builder: (context)=> SimplemodeVideo()));
                Navigator.push(context,MaterialPageRoute(builder: (context)=> SimpleVideo1()));
                }, child:Text("Video \nMode",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 24))))
              
              ), 
              
            ],
            ),
          ),
        ),
        
      );
  }
}