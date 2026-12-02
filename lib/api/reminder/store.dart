class ReminderStoreBody {
  String? reason;
  String? reminderDate;
  int? studentId;

  ReminderStoreBody({this.reason, this.reminderDate, this.studentId});

  ReminderStoreBody.fromJson(Map<String, dynamic> json) {
    reason = json['reason'];
    reminderDate = json['reminder_date'];
    studentId = json['student_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['reason'] = this.reason;
    data['reminder_date'] = this.reminderDate;
    data['student_id'] = this.studentId;
    return data;
  }
}



class ReminderStoreResult {
  int? studentId;

  ReminderStoreResult({this.studentId});

  ReminderStoreResult.fromJson(Map<String, dynamic> json) {
    studentId = json['student_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['student_id'] = this.studentId;
    return data;
  }
}