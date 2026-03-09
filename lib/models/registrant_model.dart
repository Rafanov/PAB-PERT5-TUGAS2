class Registrant {
  final String id;
  final String name;
  final String email;
  final String gender;
  final String program;
  final DateTime dateOfBirth;
  final DateTime createdAt;

  Registrant({
    required this.id,
    required this.name,
    required this.email,
    required this.gender,
    required this.program,
    required this.dateOfBirth,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  int get age {
    final now = DateTime.now();
    int age = now.year - dateOfBirth.year;
    if (now.month < dateOfBirth.month ||
        (now.month == dateOfBirth.month && now.day < dateOfBirth.day)) {
      age--;
    }
    return age;
  }

  String get formattedDob {
    final m = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
      'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'
    ];
    return '${dateOfBirth.day} ${m[dateOfBirth.month]} ${dateOfBirth.year}';
  }

  String get registeredTime {
    return '${createdAt.day}/${createdAt.month}/${createdAt.year} '
        '${createdAt.hour.toString().padLeft(2, '0')}:'
        '${createdAt.minute.toString().padLeft(2, '0')}';
  }
}