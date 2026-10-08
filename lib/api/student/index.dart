class StudentIndexResult {
  List<Students>? students;
  List<Tags>? tags;

  StudentIndexResult({this.students, this.tags});

  StudentIndexResult.fromJson(Map<String, dynamic> json) {
    if (json['students'] != null) {
      students = <Students>[];
      json['students'].forEach((v) {
        students!.add(Students.fromJson(v));
      });
    }
    if (json['tags'] != null) {
      tags = <Tags>[];
      json['tags'].forEach((v) {
        tags!.add(Tags.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (students != null) {
      data['students'] = students!.map((v) => v.toJson()).toList();
    }
    if (tags != null) {
      data['tags'] = tags!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Students {
  int? id;
  String? givenName;
  String? familyName;
  List<int>? tags;

  Students({this.id, this.givenName, this.familyName, this.tags});

  Students.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    givenName = json['given_name'];
    familyName = json['family_name'];
    tags = json['tags'].cast<int>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['given_name'] = givenName;
    data['family_name'] = familyName;
    data['tags'] = tags;
    return data;
  }
}

class Tags {
  int? id;
  String? text;
  String? color;
  String? createdAt;
  String? updatedAt;

  Tags({this.id, this.text, this.color, this.createdAt, this.updatedAt});

  Tags.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    text = json['text'];
    color = json['color'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['text'] = text;
    data['color'] = color;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
