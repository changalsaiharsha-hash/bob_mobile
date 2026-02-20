import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:bank_of_baroda/features/candidate/document_verification_screen.dart';

class CandidateHomeScreen extends StatelessWidget {
  const CandidateHomeScreen({super.key});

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
          _headerWithSearch(context),
          const SizedBox(height: 10),
          _statsSection(),
          const SizedBox(height: 6),
          _candidateList(),
        ],
      ),
    );
  }

  //HEADER
  Widget _headerWithSearch(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        16,
        MediaQuery.of(context).padding.top + 14,
        16,
        30,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFFF46A1F),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(22)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              CircleAvatar(
                radius: 18,
                backgroundImage: AssetImage('assets/profile.jpg'),
              ),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hi, Srinivas V",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Zonal HR Manager",
                    style:
                    TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                ],
              ),
              Spacer(),
              Icon(Icons.menu, color: Colors.white),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFE65A16),
              borderRadius: BorderRadius.circular(22),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: const Row(
              children: [
                Icon(Icons.search, color: Colors.white, size: 18),
                SizedBox(width: 8),
                Text(
                  "Search Candidate",
                  style:
                  TextStyle(color: Colors.white70, fontSize: 15),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //STATS
  Widget _statsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Candidates Document Verification",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF022E7E),
            ),
          ),
          const SizedBox(height: 1),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.9,
            children: [
              _statCard(
                "TOTAL\nCANDIDATES",
                "18",
                Icons.person,
                const Color(0xFFEAF0F8),
                const Color(0xFF022E7E),
              ),
              _statCard(
                "PENDING\nREVIEW",
                "17",
                Icons.schedule,
                Colors.orange.shade50,
                Colors.orange,
              ),
              _statCard(
                "VERIFIED",
                "1",
                Icons.check_circle,
                Colors.green.shade50,
                Colors.green,
              ),
              _statCard(
                "ACTION\nREQUIRED",
                "0",
                Icons.cancel,
                Colors.red.shade50,
                Colors.red,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statCard(
      String title, String count, IconData icon, Color bg, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration:
      BoxDecoration(color: bg, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: color)),
                const SizedBox(height: 6),
                Text(count,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: color)),
              ],
            ),
          ),
          Icon(icon, color: color. withOpacity(0.6)),
        ],
      ),
    );
  }

  //LIST
  Widget _candidateList() {
    final candidates = [
      {
        "name": "Aarav Sharma",
        "role": "Probationary Officer",
        "status": "Verified",
        "date": "1/30/2026"
      },
      {
        "name": "Vihaan Verma",
        "role": "Clerk",
        "status": "In Progress",
        "date": "1/25/2026"
      },
      {
        "name": "Aditya Patel",
        "role": "Specialist Officer",
        "status": "In Progress",
        "date": "1/23/2026"
      },
      {
        "name": "Sai Singh",
        "role": "Probationary Officer",
        "status": "In Progress",
        "date": "1/22/2026"
      },
      {
        "name": "Reyansh Gupta",
        "role": "Clerk",
        "status": "In Progress",
        "date": "2/2/2026"
      },
      {
        "name": "Diya Kumar",
        "role": "Specialist Officer",
        "status": "In Progress",
        "date": "1/31/2026"
      },
    ];

    return Expanded(
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: candidates.length,
        itemBuilder: (context, index) {
          final c = candidates[index];
          return _candidateCard(
            c["name"]!,
            c["role"]!,
            c["status"]!,
            c["date"]!,
            context,
          );
        },
      ),
    );
  }

  //CARD
  Widget _candidateCard(
      String name,
      String role,
      String status,
      String date,
      BuildContext context,
      ) {
    final isVerified = status == "Verified";

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 22,
              backgroundImage: AssetImage('assets/profile.jpg'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14)),
                  Text(role,
                      style: const TextStyle(
                          fontSize: 12, color: Colors.blueGrey)),
                  const Text(
                    "ID: CAND-1000\nPh: XXXXX XXXXX",
                    style: TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _statusBadge(isVerified),
                const SizedBox(height: 8),
                Text(
                  "Applied On\n$date",
                  textAlign: TextAlign.right,
                  style:
                  const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  //STATUS BADGE
  Widget _statusBadge(bool isVerified) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isVerified
            ? const Color(0xFFE7F7EE)
            : Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
        border: isVerified
            ? Border.all(color: const Color(0xFF2ECC71))
            : null,
      ),
      child: Text(
        isVerified ? "Verified" : "In Progress",
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: isVerified
              ? const Color(0xFF2ECC71)
              : const Color(0xFF3F6ED3),
        ),
      ),
    );
  }
}
