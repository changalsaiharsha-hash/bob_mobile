class CandidateModel {
  final String id;
  final String name;
  final String role;
  bool isVerified;

  CandidateModel({
    required this.id,
    required this.name,
    required this.role,
    required this.isVerified,
  });

  // 👇 THIS IS IMPORTANT
  factory CandidateModel.fromJson(Map<String, dynamic> json) {
    return CandidateModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      role: json['role'] ?? '',
      isVerified: json['isVerified'] ?? false,
    );
  }
}
