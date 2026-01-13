class MarksService {
  // email -> (course -> mark)
  static final Map<String, Map<String, double>> _marks = {
    'meyghorab@gmail.com': {
      'Maths': 15.0,
      'Computer Science': 18.5,
      'Physics': 12.0,
    },
    'student2@gmail.com': {
      'Maths': 12.0,
      'Computer Science': 14.0,
    },
  };

  static Map<String, double>? getMarksFor(String email) {
    return _marks[email];
  }

  static void setMark(String email, String course, double value) {
    final studentMarks = _marks.putIfAbsent(email, () => {});
    studentMarks[course] = value;
  }
}
