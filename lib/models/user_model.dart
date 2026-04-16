class User {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String image;
  final String phone;
  final String username;
  final int age;
  final String gender;
  final String company;
  final String city;
  final String country;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.image,
    required this.phone,
    required this.username,
    required this.age,
    required this.gender,
    required this.company,
    required this.city,
    required this.country,
  });

  String get fullName => '$firstName $lastName';

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      image: json['image'] ?? '',
      phone: json['phone'] ?? '',
      username: json['username'] ?? '',
      age: json['age'] ?? 0,
      gender: json['gender'] ?? '',
      company: (json['company'] as Map<String, dynamic>?)?['name'] ?? '',
      city: (json['address'] as Map<String, dynamic>?)?['city'] ?? '',
      country: (json['address'] as Map<String, dynamic>?)?['country'] ?? '',
    );
  }
}
