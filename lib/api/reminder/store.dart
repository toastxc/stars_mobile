class ReminderStoreResult {
  Reminder? reminder;

  ReminderStoreResult({this.reminder});

  ReminderStoreResult.fromJson(Map<String, dynamic> json) {
    reminder = json['reminder'] != null
      ? Reminder.fromJson(json['reminder']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (reminder != null) {
      data['reminder'] = reminder!.toJson();
    }
    return data;
  }
}

class Reminder {
  int? studentId;
  int? lecturerId;
  DateTime? dateTime;
  String? reason;
  int? id;

  Reminder({this.studentId, this.lecturerId, this.dateTime, this.reason, this.id});

  Reminder.fromJson(Map<String, dynamic> json) {
    studentId = json['student_id'];
    lecturerId = json['lecturer_id'];
    dateTime = json['date_time'] != null
      ? DateTime.parse(json['date_time']) : null;
    reason = json['reason'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['student_id'] = studentId;
    data['lecturer_id'] = lecturerId;
    data['date_time'] = dateTime?.toIso8601String();
    data['reason'] = reason;
    data['id'] = id;
    return data;
  }
}
