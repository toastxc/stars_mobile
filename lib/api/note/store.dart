class NoteSend {
  String content;
  NoteSend({required this.content});
}

class NoteStoreResult {
  Note? note;

  NoteStoreResult({this.note});

  NoteStoreResult.fromJson(Map<String, dynamic> json) {
    note = json['note'] != null ? Note.fromJson(json['note']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (note != null) {
      data['note'] = note!.toJson();
    }
    return data;
  }
}

class Note {
  int? studentId;
  int? lecturerId;
  String? content;
  int? id;

  Note({this.studentId, this.lecturerId, this.content, this.id});

  Note.fromJson(Map<String, dynamic> json) {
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
