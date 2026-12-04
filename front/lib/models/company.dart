class Company {
  final int id;
  String name;
  String? city;
  final DateTime createdAt;

  Company({
    required this.id,
    required this.name,
    this.city,
    required this.createdAt,
  });
}