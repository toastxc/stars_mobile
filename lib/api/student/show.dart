class StudentShowResult {
  Student? student;
  Null reminder;
  List<Notes>? notes;

  StudentShowResult({this.student, this.reminder, this.notes});

  StudentShowResult.fromJson(Map<String, dynamic> json) {
    student =
        json['student'] != null ? Student.fromJson(json['student']) : null;
    reminder = json['reminder'];
    if (json['notes'] != null) {
      notes = <Notes>[];
      json['notes'].forEach((v) {
        notes!.add(Notes.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (student != null) {
      data['student'] = student!.toJson();
    }
    data['reminder'] = reminder;
    if (notes != null) {
      data['notes'] = notes!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Student {
  int? id;
  String? givenName;
  String? familyName;
  String? createdAt;
  String? updatedAt;

  Student(
      {this.id,
      this.givenName,
      this.familyName,
      this.createdAt,
      this.updatedAt});

  Student.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    givenName = json['given_name'];
    familyName = json['family_name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['given_name'] = givenName;
    data['family_name'] = familyName;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class Notes {
  int? id;
  int? studentId;
  int? lecturerId;
  String? content;
  String? createdAt;
  String? updatedAt;

  Notes(
      {this.id,
      this.studentId,
      this.lecturerId,
      this.content,
      this.createdAt,
      this.updatedAt});

  Notes.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    studentId = json['student_id'];
    lecturerId = json['lecturer_id'];
    content = json['content'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['student_id'] = studentId;
    data['lecturer_id'] = lecturerId;
    data['content'] = content;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
