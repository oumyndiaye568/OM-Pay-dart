class OtpResponse {
  final String otp;

  OtpResponse({required this.otp});

  factory OtpResponse.fromJson(Map<String, dynamic> json) {
    return OtpResponse(otp: json['otp']);
  }

  Map<String, dynamic> toJson() {
    return {'otp': otp};
  }
}