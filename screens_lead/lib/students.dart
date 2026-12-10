class Student {
  const Student({required this.name, required this.group, required this.email});

  final String name;
  final String group;
  final String email;

  Student copyWith({String? name}) =>
      Student(name: name ?? this.name, group: group, email: email);
}

const students = [
  Student(name: 'Aida Akhmetova', group: '16:00–16:50', email: 'aida@kbtu.kz'),
  Student(name: 'Dias Nurlanov', group: '16:00–16:50', email: 'dias@kbtu.kz'),
  Student(name: 'Madina Serik', group: '16:00–16:50', email: 'madina@kbtu.kz'),
  Student(
    name: 'Alikhan Bekov',
    group: '16:00–16:50',
    email: 'alikhan@kbtu.kz',
  ),
  Student(
    name: 'Zhanel Tolegen',
    group: '16:00–16:50',
    email: 'zhanel@kbtu.kz',
  ),
  Student(name: 'Arman Kairat', group: '16:00–16:50', email: 'arman@kbtu.kz'),
  Student(name: 'Kamila Dosym', group: '16:00–16:50', email: 'kamila@kbtu.kz'),
  Student(name: 'Yerlan Sadyk', group: '16:00–16:50', email: 'yerlan@kbtu.kz'),
];
