class Compte {
  final String id;
  final String idUser;
  final double solde;
  final String devise;

  Compte({
    required this.id,
    required this.idUser,
    required this.solde,
    required this.devise,
  });

  factory Compte.fromJson(Map<String, dynamic> json) {
    final metadata = json['metadata'] as Map<String, dynamic>? ?? {};
    return Compte(
      id: json['id'] ?? '',
      idUser: json['id_client'] ?? '',
      solde: (metadata['solde'] as num?)?.toDouble() ?? (json['solde'] as num?)?.toDouble() ?? 0.0,
      devise: metadata['devise'] ?? json['devise'] ?? 'FCFA',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_user': idUser,
      'solde': solde,
      'devise': devise,
    };
  }
}

class Transaction {
  final String id;
  final String idCompte;
  final String type; // debit, credit
  final double montant;
  final String devise;
  final String? description;
  final DateTime dateTransaction;
  final String? recipientPhone;
  final String? recipientName;

  Transaction({
    required this.id,
    required this.idCompte,
    required this.type,
    required this.montant,
    required this.devise,
    this.description,
    required this.dateTransaction,
    this.recipientPhone,
    this.recipientName,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    final metadata = json['metadata'] as Map<String, dynamic>? ?? {};
    return Transaction(
      id: json['id'] ?? '',
      idCompte: json['id_compte'] ?? '',
      type: json['type'] ?? '',
      montant: json['montant'] is num ? (json['montant'] as num).toDouble() : double.tryParse(json['montant']?.toString() ?? '0') ?? 0.0,
      devise: json['devise'] ?? 'FCFA',
      description: json['description'],
      dateTransaction: json['date_transaction'] != null ? DateTime.parse(json['date_transaction']) : DateTime.now(),
      recipientPhone: metadata['recipient_phone'],
      recipientName: metadata['recipient_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_compte': idCompte,
      'type': type,
      'montant': montant,
      'devise': devise,
      'description': description,
      'date_transaction': dateTransaction.toIso8601String(),
      'metadata': {
        'recipient_phone': recipientPhone,
        'recipient_name': recipientName,
      },
    };
  }
}
