// class UserModel {
//   User? user;
//   String? token;

//   UserModel({user, token});

//   UserModel.fromJson(Map<String, dynamic> json) {
//     user = json['user'] != null ? User.fromJson(json['user']) : null;
//     token = json['token'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     if (user != null) {
//       data['user'] = user!.toJson();
//     }
//     data['token'] = token;
//     return data;
//   }
// }

// class User {
//   String? sId;
//   String? email;
//   String? password;
//   String? role;
//   bool? isVerified;
//   bool? isProfileCompleted;
//   String? createdAt;
//   String? updatedAt;
//   int? iV;
//   String? dob;
//   String? firstName;
//   String? lastName;
//   String? middleName;
//   String? phoneNumber;
//   ProfilePicture? profilePicture;

//   User({
//     sId,
//     email,
//     password,
//     role,
//     isVerified,
//     isProfileCompleted,
//     createdAt,
//     updatedAt,
//     iV,
//     dob,
//     firstName,
//     lastName,
//     middleName,
//     phoneNumber,
//     profilePicture,
//   });

//   User.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     email = json['email'];
//     password = json['password'];
//     role = json['role'];
//     isVerified = json['isVerified'];
//     isProfileCompleted = json['isProfileCompleted'];
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//     iV = json['__v'];
//     dob = json['dob'];
//     firstName = json['firstName'];
//     lastName = json['lastName'];
//     middleName = json['middleName'];
//     phoneNumber = json['phoneNumber'];
//     profilePicture = json['profilePicture'] != null
//         ? ProfilePicture.fromJson(json['profilePicture'])
//         : null;
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['_id'] = sId;
//     data['email'] = email;
//     data['password'] = password;
//     data['role'] = role;
//     data['isVerified'] = isVerified;
//     data['isProfileCompleted'] = isProfileCompleted;
//     data['createdAt'] = createdAt;
//     data['updatedAt'] = updatedAt;
//     data['__v'] = iV;
//     data['dob'] = dob;
//     data['firstName'] = firstName;
//     data['lastName'] = lastName;
//     data['middleName'] = middleName;
//     data['phoneNumber'] = phoneNumber;
//     if (profilePicture != null) {
//       data['profilePicture'] = profilePicture!.toJson();
//     }
//     return data;
//   }
// }

// class ProfilePicture {
//   String? sId;
//   String? userId;
//   String? type;
//   String? url;
//   int? iV;

//   ProfilePicture({sId, userId, type, url, iV});

//   ProfilePicture.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     userId = json['userId'];
//     type = json['type'];
//     url = json['url'];
//     iV = json['__v'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['_id'] = sId;
//     data['userId'] = userId;
//     data['type'] = type;
//     data['url'] = url;
//     data['__v'] = iV;
//     return data;
//   }
// }

class UserModel {
  User? user;
  String? token;
  Question? question;

  UserModel({this.user, this.token, this.question});

  UserModel.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    token = json['token'] ?? "";
    question =
        json['question'] != null ? Question.fromJson(json['question']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (user != null) {
      data['user'] = user!.toJson();
    }
    data['token'] = token;
    if (question != null) {
      data['question'] = question!.toJson();
    }
    return data;
  }
}

class User {
  bool? isDeleted;
  bool? notificationToggle;
  String? sId;
  String? email;
  String? password;
  String? role;
  bool? isVerified;
  bool? isProfileCompleted;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? dob;
  String? firstName;
  String? lastName;
  String? middleName;
  String? phoneNumber;
  ProfilePicture? profilePicture;
  bool? isOnline;
  bool? isSubscribed;
  String? socketId;

  User(
      {this.isDeleted,
      this.notificationToggle,
      this.sId,
      this.email,
      this.password,
      this.role,
      this.isVerified,
      this.isProfileCompleted,
      this.createdAt,
      this.updatedAt,
      this.iV,
      this.dob,
      this.firstName,
      this.lastName,
      this.middleName,
      this.phoneNumber,
      this.isOnline,
      this.isSubscribed,
      this.socketId,
      this.profilePicture});

  User.fromJson(Map<String, dynamic> json) {
    isDeleted = json['isDeleted'];
    notificationToggle = json['notificationToggle'];
    sId = json['_id'];
    email = json['email'];
    password = json['password'];
    role = json['role'];
    isVerified = json['isVerified'];
    isProfileCompleted = json['isProfileCompleted'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    dob = json['dob'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    middleName = json['middleName'];
    phoneNumber = json['phoneNumber'];
    isOnline = json['isOnline'];
    isSubscribed = json['is_subscribed'];
    socketId = json['socketId'];
    profilePicture = json['profilePicture'] != null
        ? ProfilePicture.fromJson(json['profilePicture'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['isDeleted'] = isDeleted;
    data['notificationToggle'] = notificationToggle;
    data['_id'] = sId;
    data['email'] = email;
    data['password'] = password;
    data['role'] = role;
    data['isVerified'] = isVerified;
    data['isProfileCompleted'] = isProfileCompleted;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    data['dob'] = dob;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['middleName'] = middleName;
    data['phoneNumber'] = phoneNumber;
    if (profilePicture != null) {
      data['profilePicture'] = profilePicture!.toJson();
    }
    return data;
  }
}

class ProfilePicture {
  String? sId;
  String? userId;
  String? type;
  String? url;
  int? iV;

  ProfilePicture({sId, userId, type, url, iV});

  ProfilePicture.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    type = json['type'];
    url = json['url'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['userId'] = userId;
    data['type'] = type;
    data['url'] = url;
    data['__v'] = iV;
    return data;
  }
}

class Question {
  String? sId;
  String? question;
  int? iV;

  Question({this.sId, this.question, this.iV});

  Question.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    question = json['question'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['question'] = question;
    data['__v'] = iV;
    return data;
  }
}
