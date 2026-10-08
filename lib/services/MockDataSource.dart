// import note model
// import student model

class MockDataSource {
  final List<Student> students = [];
  final List<Note> notes = [];

  Future initialise() async {}

  static Future<MockDataSource> createAsync() async {
    return MockDataSource();
  }

  // STUDENT METHODS

  Future<List<Student>> getStudents() async {
    return students;
  }

  Future<Student?> getStudent(String id) async {
    Student student = students.firstWhere((x) => x.id == id);
    return student;
  }

  Future<bool> addStudent(Student student) async {
    students.add(student);
    return true;
  }

  Future<bool> editStudent(Student student) async {
    int index = students.indexWhere((x) => x.id == student.id);
    if (index >= 0) {
      students[index] = student;
    }
    return (index >= 0);
  }

  Future<bool> deleteStudent(Student student) async {
    return students.remove(student);
  }

  // NOTE METHODS

  Future<List<Note>> getNotesForStudent(String studentId) async {
    return notes.where((note) => note.studentId == studentId).toList();
  }

  Future<Note?> getNote(String id) async {
    Note note = notes.firstWhere((x) => x.id == id);
    return note;
  }

  Future<bool> addNote(Note note) async {
    notes.add(note);
    return true;
  }

  Future<bool> editNote(Note note) async {
    int index = notes.indexWhere((x) => x.id == note.id);
    if (index >= 0) {
      notes[index] = note;
    }
    return (index >= 0);
  }

  Future<bool> deleteNote(Note note) async {
    return notes.remove(note);
}
