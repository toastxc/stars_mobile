class ReminderDestroyResult {
  Student? student;

  ReminderDestroyResult({this.student});

  ReminderDestroyResult.fromJson(Map<String, dynamic> json) {
    student = json['student'] != null
        ? Student.fromJson(json['student'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (student != null) {
      data['student'] = student!.toJson();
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