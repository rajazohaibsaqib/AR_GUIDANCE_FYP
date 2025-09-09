
import 'package:flutter/material.dart';

class Userlog {
  int? log_id;
  int user_id,camera_mode;
  String detected_object,alert,img_path;
  double distance;
  DateTime date;          // Stores only date (YYYY-MM-DD)
  TimeOfDay time;
  bool? islatest;


  Userlog({
    this.log_id,
    required this.user_id,
    required this.alert,
    required this.camera_mode,
    required this.date,
    required this.time,
    required this.detected_object,
    required this.distance,
    required this.img_path,
    this.islatest
  });
  static Userlog fromJson(Map<String,dynamic> json){
    DateTime fullDateTime = DateTime.parse("${json["date"]} ${json["time"]}");
  
  // Extract just the date portion (year, month, day)
  DateTime date = DateTime(fullDateTime.year, fullDateTime.month, fullDateTime.day);
  
  // Extract just the time portion
  TimeOfDay time = TimeOfDay(hour: fullDateTime.hour, minute: fullDateTime.minute);
    return Userlog(
    log_id: json["log_id"],
    user_id: json["user_id"], 
    alert: json["alert"], 
    camera_mode:json['camera_mode'], 
    date:date,
    time: time,  
    detected_object: json["detected_object"], 
    distance: json["distance"],
    img_path: json["img_path"],
    islatest: json['islatest']
     );
  }
   static Map<String, dynamic> toJson(Userlog log) {
    // Format date as "YYYY-MM-DD"
    String formattedDate = "${log.date.year}-${log.date.month.toString().padLeft(2, '0')}-${log.date.day.toString().padLeft(2, '0')}";

    // Format time as "HH:MM"
    String formattedTime = "${log.time.hour.toString().padLeft(2, '0')}:${log.time.minute.toString().padLeft(2, '0')}";

    return {
      "log_id": log.log_id,
      "user_id": log.user_id,
      "alert": log.alert,
      "camera_mode": log.camera_mode,
      "date": formattedDate,       // Send date separately
      "time": formattedTime,       // Send time separately
      "detected_object": log.detected_object,
      "distance": log.distance,
      "img_path": log.img_path,
      "islatest": log.islatest,
    };
  }
}
