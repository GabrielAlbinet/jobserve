class Company {
  final int id;
  final String name;
  final String? city;
  final DateTime createdAt;

  Company({
    required this.id,
    required this.name,
    this.city,
    required this.createdAt,
  });
}