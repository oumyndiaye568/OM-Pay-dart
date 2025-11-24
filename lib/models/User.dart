class User {
  final String id;
  final String nom;
  final String prenom;
  final String role; // client ou merchant
  final String phoneNumber;
  final String? pinCode; // nullable
  final String password;

  User({
    required this.id,
    required this.nom,
    required this.prenom,
    required this.role,
    required this.phoneNumber,
    this.pinCode,
    required this.password,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      nom: json['nom'] ?? '',
      prenom: json['prenom'] ?? '',
      role: json['role'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      pinCode: json['pin_code'],
      password: json['password'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'prenom': prenom,
      'role': role,
      'phone_number': phoneNumber,
      'pin_code': pinCode,
      'password': password,
    };
  }
}
