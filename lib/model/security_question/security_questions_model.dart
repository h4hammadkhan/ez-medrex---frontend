import 'package:flutter/material.dart';

class SecurityQuestionModel {
  List<Question>? data;

  SecurityQuestionModel({this.data});

  SecurityQuestionModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Question>[];
      json['data'].forEach((v) {
        data!.add(Question.fromJson(v));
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

class Question {
  String? sId;
  String? question;
  TextEditingController textController = TextEditingController();
  int? iV;
  String? answer;

  Question({this.sId, this.question, this.iV, this.answer});

  Question.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    question = json['question'];
    iV = json['__v'];
    answer = json["answer"] != null ? json["answer"]["answer"] : "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['question'] = question;
    data['__v'] = iV;
    data['answer'] = answer;
    return data;
  }
}
