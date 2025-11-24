class PaiementResult {
  final String? merchantCode;
  final String? merchantName;
  final String? recipientPhone;
  final String? recipientName;

  PaiementResult({
    this.merchantCode,
    this.merchantName,
    this.recipientPhone,
    this.recipientName,
  });

  factory PaiementResult.fromJson(Map<String, dynamic> json) {
    return PaiementResult(
      merchantCode: json['merchant_code'],
      merchantName: json['merchant_name'],
      recipientPhone: json['recipient_phone'],
      recipientName: json['recipient_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (merchantCode != null) 'merchant_code': merchantCode,
      if (merchantName != null) 'merchant_name': merchantName,
      if (recipientPhone != null) 'recipient_phone': recipientPhone,
      if (recipientName != null) 'recipient_name': recipientName,
    };
  }
}