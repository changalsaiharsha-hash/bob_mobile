class CandidateProfileModel {
  final String id;
  final String name;
  final String role;
  final String candidateCode;
  final String appliedOn;
  final String status;
  final String profileImage;

  CandidateProfileModel({
    required this.id,
    required this.name,
    required this.role,
    required this.candidateCode,
    required this.appliedOn,
    required this.status,
    required this.profileImage,
  });

  factory CandidateProfileModel.fromJson(
      Map<String, dynamic> json) {
    return CandidateProfileModel(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
      role: json['role'] ?? "",
      candidateCode: json['candidateCode'] ?? "",
      appliedOn: json['appliedOn'] ?? "",
      status: json['status'] ?? "",
      profileImage: json['profileImage'] ??
          "https://via.placeholder.com/150",
    );
  }
}
