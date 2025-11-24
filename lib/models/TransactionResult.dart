class TransactionResult {
  final String recipientName;
  final String recipientSurname;
  final String recipientPhone;

  TransactionResult({
    required this.recipientName,
    required this.recipientSurname,
    required this.recipientPhone,
  });

  factory TransactionResult.fromJson(Map<String, dynamic> json) {
    return TransactionResult(
      recipientName: json['recipient_name'] ?? '',
      recipientSurname: json['recipient_surname'] ?? '',
      recipientPhone: json['recipient_phone'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'recipient_name': recipientName,
      'recipient_surname': recipientSurname,
      'recipient_phone': recipientPhone,
    };
  }
}