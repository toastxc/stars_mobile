class ReminderEditBody {
  String? content;

  ReminderEditBody({this.content});

  ReminderEditBody.fromJson(Map<String, dynamic> json) {
    content = json['content'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['content'] = content;
    return data;
  }
}