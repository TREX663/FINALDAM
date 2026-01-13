class Student {
  final String firstName;
  final String lastName;
  final String email;
  final String group;
  final String place; // place of birth / residence
  final String dateOfBirth; // simple string, e.g. 1998-05-12 or '12/05/1998'
  final String fieldOfStudy; // e.g. 'Computer Science'
  final String? photoPath; // asset path for student's photo (optional)

  const Student({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.group,
    this.place = '',
    this.dateOfBirth = '',
    this.fieldOfStudy = 'Computer Science',
    this.photoPath,
  });
}
