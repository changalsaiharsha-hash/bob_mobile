import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/candidate_profile_model.dart';
import '../auth/screens/login_screen.dart';
import '../candidate/services/candidate_api_service.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<CandidateProfileModel> candidates = [];
  bool isLoading = true;

  String recruiterName = "";
  String recruiterImage = "";

  @override
  void initState() {
    super.initState();
    loadRecruiter();
    loadCandidates();
  }

  /// ✅ Load recruiter name + image from SharedPreferences
  Future<void> loadRecruiter() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      recruiterName = prefs.getString("recruiter_name") ?? "";
      recruiterImage = prefs.getString("recruiter_image") ?? "";
    });
  }

  /// ✅ Load candidates from API
  Future<void> loadCandidates() async {
    try {
      final customDate = DateTime(2026, 04, 10);

      final formattedDate =
          "${customDate.year}-${customDate.month.toString().padLeft(2, '0')}-${customDate.day.toString().padLeft(2, '0')}";

      await CandidateApiService.fetchZonalCandidates(
        date: formattedDate,
      );



      final List<dynamic> response =
      await CandidateApiService.fetchZonalCandidates(
        date: formattedDate,

      );

      setState(() {
        candidates = response
            .map((e) => CandidateProfileModel.fromJson(e))
            .toList();
        isLoading = false;
      });
    } catch (e) {
      debugPrint("Error loading candidates: $e");
      setState(() => isLoading = false);
    }
  }

  /// ✅ Logout
  Future<void> logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  int get totalCandidates => candidates.length;

  int get verifiedCount =>
      candidates.where((c) => c.status.toLowerCase() == "verified").length;

  int get pendingCount =>
      candidates.where((c) => c.status.toLowerCase() != "verified").length;

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Color(0xFFF46A1F),
        statusBarIconBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      body: Column(
        children: [
          _header(context),
          const SizedBox(height: 10),
          _statsSection(),
          const SizedBox(height: 8),
          Expanded(
            child: _candidateList(),
          ),
        ],
      ),
    );
  }

  /// ✅ HEADER
  Widget _header(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        16,
        MediaQuery.of(context).padding.top + 14,
        16,
        28,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFFF46A1F),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(22)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // CircleAvatar(
              //   radius: 18,
              //   backgroundImage: recruiterImage.isNotEmpty
              //       ? NetworkImage(recruiterImage)
              //       : const AssetImage('assets/profile.jpg')
              //   as ImageProvider,
              // ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hi, $recruiterName",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Zonal HR Manager",
                    style: TextStyle(
                        color: Colors.white70, fontSize: 11),
                  ),
                ],
              ),
              const Spacer(),

              /// Hamburger menu
              PopupMenuButton<String>(
                icon: const Icon(Icons.menu, color: Colors.white),
                onSelected: (value) {
                  if (value == "logout") logout(context);
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: "logout",
                    child: Row(
                      children: [
                        Icon(Icons.logout, color: Colors.red),
                        SizedBox(width: 8),
                        Text("Logout"),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 14),

          /// SEARCH BAR
          Container(
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFE65A16),
              borderRadius: BorderRadius.circular(22),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: const Row(
              children: [
                Icon(Icons.search,
                    color: Colors.white, size: 18),
                SizedBox(width: 8),
                Text(
                  "Search Candidate",
                  style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// ✅ STATS SECTION
  Widget _statsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.9,
        children: [
          _statCard("TOTAL\nCANDIDATES",
              totalCandidates.toString(),
              Icons.person,
              const Color(0xFFEAF0F8),
              const Color(0xFF022E7E)),
          _statCard("PENDING\nREVIEW",
              pendingCount.toString(),
              Icons.schedule,
              Colors.orange.shade50,
              Colors.orange),
          _statCard("VERIFIED",
              verifiedCount.toString(),
              Icons.check_circle,
              Colors.green.shade50,
              Colors.green),
          _statCard("ACTION\nREQUIRED",
              "0",
              Icons.cancel,
              Colors.red.shade50,
              Colors.red),
        ],
      ),
    );
  }

  Widget _statCard(
      String title,
      String count,
      IconData icon,
      Color bgColor,
      Color iconColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              mainAxisAlignment:
              MainAxisAlignment.center,
              children: [
                Text(title,
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: iconColor)),
                const SizedBox(height: 6),
                Text(count,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: iconColor)),
              ],
            ),
          ),
          Icon(icon,
              color: iconColor.withOpacity(0.6),
              size: 26),
        ],
      ),
    );
  }

  /// ✅ Candidate List
  Widget _candidateList() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: candidates.length,
      itemBuilder: (context, index) {
        final candidate = candidates[index];

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 6,
              )
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundImage:
                NetworkImage(candidate.profileImage),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(candidate.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14)),
                    Text(candidate.role,
                        style: const TextStyle(
                            fontSize: 12,
                            color: Colors.blueGrey)),
                    Text(
                      "ID: ${candidate.candidateCode}",
                      style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
