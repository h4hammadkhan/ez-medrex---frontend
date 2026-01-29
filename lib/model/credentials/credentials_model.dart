class CredModel {
  List<CredsData>? data;

  CredModel({this.data});

  CredModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <CredsData>[];
      json['data'].forEach((v) {
        data!.add(CredsData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class CredsData {
  String? sId;
  String? title;
  String? portalUrl;
  String? userId;
  String? userName;
  String? password;
  String? createdAt;
  String? updatedAt;
  int? iV;

  CredsData({this.sId, this.title, this.portalUrl, this.userId, this.userName, this.password, this.createdAt, this.updatedAt, this.iV});

  CredsData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    portalUrl = json['portalUrl'];
    userId = json['userId'];
    userName = json['userName'];
    password = json['password'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['title'] = title;
    data['portalUrl'] = portalUrl;
    data['userId'] = userId;
    data['userName'] = userName;
    data['password'] = password;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}
