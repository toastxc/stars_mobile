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
  String? givenName;
  String? familyName;
  int? id;
  List<int>? tags;

  Students({this.givenName, this.familyName, this.id, this.tags});

  Students.fromJson(Map<String, dynamic> json) {
    givenName = json['given_name'];
    familyName = json['family_name'];
    id = json['id'];
    tags = json['tags'].cast<int>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['given_name'] = givenName;
    data['family_name'] = familyName;
    data['id'] = id;
    data['tags'] = tags;
    return data;
  }
}

class Tags {
  String? text;
  String? color;
  int? id;

  Tags({this.text, this.color, this.id});

  Tags.fromJson(Map<String, dynamic> json) {
    text = json['text'];
    color = json['color'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['text'] = text;
    data['color'] = color;
    data['id'] = id;
    return data;
  }
}
