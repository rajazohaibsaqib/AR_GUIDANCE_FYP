import 'package:ar_guidance_fyp/Global/Global.dart';

class Userpreferences {
  int? pre_id;
  int user_id;
  double distance_threshold,peripheral_threshold;
  bool distance_status,peripheral_status,color_status;

  String redc,yellowc,greenc,volume_intensity,text_size;
  Userpreferences({
    this.pre_id,
    required this.user_id,
    required this.color_status,
    required this.distance_status,
    required this.distance_threshold,
    required this.peripheral_status,
    required this.peripheral_threshold,
    required this.redc,
    required this.yellowc,
    required this.greenc,
    required this.volume_intensity,
    required this.text_size

  });
  static Map<String,dynamic> toJSon(Userpreferences userpref){
    return {
      "user_id":userpref.user_id,
      "peripheral_threshold":userpref.peripheral_threshold,
      "distance_threshold":userpref.distance_threshold,
      "distance_status":userpref.distance_status,
      "peripheral_status":userpref.peripheral_status,
      "color_status":userpref.color_status,
      "volume_intensity":userpref.volume_intensity,
      "text_size":userpref.text_size,
      "swap_red_blue":userpref.redc,
      "swap_green_yellow":userpref.greenc,
      "swap_yellow_white":userpref.yellowc
    };
  }
  static Userpreferences fromJson(Map<String,dynamic> json){
    return Userpreferences(
    pre_id: json["pre_id"],
    user_id: json["user_id"], 
    color_status: json["color_status"],
    distance_status: json["distance_status"], 
    distance_threshold: json["distance_threshold"], 
    peripheral_status: json["peripheral_status"], 
    peripheral_threshold: json["peripheral_threshold"],
    redc:json['swap_red_blue'],greenc:json['swap_green_yellow'],yellowc:json['swap_yellow_white'],
    volume_intensity: json['volume_intensity'],text_size: json['text_size']
    );
    
  }

}