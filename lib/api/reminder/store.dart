class ReminderStoreResult {
  Reminder? reminder;

  ReminderStoreResult({this.reminder});

  ReminderStoreResult.fromJson(Map<String, dynamic> json) {
    reminder = json['reminder'] != null ? Reminder.fromJson(json['reminder']) : null;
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
  DateTime? reminderDate;
  String? content;
  int? id;

  Reminder({this.studentId, this.lecturerId, this.reminderDate, this.content, this.id});

  Reminder.fromJson(Map<String, dynamic> json) {
    studentId = json['student_id'];
    lecturerId = json['lecturer_id'];
    reminderDate = json['reminder_date'];
    content = json['content'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['student_id'] = studentId;
    data['lecturer_id'] = lecturerId;
    data['reminder_date'] = reminderDate;
    data['content'] = content;
    data['id'] = id;
    return data;
  }
}
