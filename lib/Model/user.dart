class User {
  int? user_id;
  String fullname,password,email;
  int? isLogout;
  User({this.user_id,required this.fullname,required this.password,required this.email,this.isLogout});

 static Map<String,dynamic> toJSon(User user){
    return {
      "full_name":user.fullname,
      "email":user.email,
      "password":user.password,
      "isLogOut":user.isLogout
    };
  }
  static User fromJson(Map<String,dynamic> json){
    return User(user_id: json["user_id"],
    fullname:json["full_name"],
    password:json["password"], 
    email:json["email"],
    isLogout: json["isLogOut"]);
  }


}