class Marchand {
  final String nom;
  final String codeMarchand;
  final String telephone;
  final String? email;
  final String? adresse;
  final String statut; // actif, inactif

  Marchand({
    required this.nom,
    required this.codeMarchand,
    required this.telephone,
    this.email,
    this.adresse,
    required this.statut,
  });

  factory Marchand.fromJson(Map<String, dynamic> json) {
    return Marchand(
      nom: json['nom'],
      codeMarchand: json['code_marchand'],
      telephone: json['telephone'],
      email: json['email'],
      adresse: json['adresse'],
      statut: json['statut'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'code_marchand': codeMarchand,
      'telephone': telephone,
      'email': email,
      'adresse': adresse,
      'statut': statut,
    };
  }
}
