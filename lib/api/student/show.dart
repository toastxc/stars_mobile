import 'package:stars_mobile/api/reminder/store.dart';

class StudentShowResult {
  Student? student;
  List<Notes>? notes;

  StudentShowResult({this.student, this.notes});

  StudentShowResult.fromJson(Map<String, dynamic> json) {
    student = json['student'] != null
        ? Student.fromJson(json['student'])
        : null;
    if (json['notes'] != null) {
      notes = <Notes>[];
      json['notes'].forEach((v) {
        notes!.add(Notes.fromJson(v));
      });
    }
  }

  List<Reminder>? get reminders => null;

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (student != null) {
      data['student'] = student!.toJson();
    }
    if (notes != null) {
      data['notes'] = notes!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Student {
  String? givenName;
  String? familyName;
  int? id;

  Student({this.givenName, this.familyName, this.id});

  Student.fromJson(Map<String, dynamic> json) {
    givenName = json['given_name'];
    familyName = json['family_name'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['given_name'] = givenName;
    data['family_name'] = familyName;
    data['id'] = id;
    return data;
  }
}

class Notes {
  int? studentId;
  int? lecturerId;
  String? content;
  int? id;

  Notes({this.studentId, this.lecturerId, this.content, this.id});

  Notes.fromJson(Map<String, dynamic> json) {
    studentId = json['student_id'];
    lecturerId = json['lecturer_id'];
    content = json['content'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['student_id'] = studentId;
    data['lecturer_id'] = lecturerId;
    data['content'] = content;
    data['id'] = id;
    return data;
  }
}
