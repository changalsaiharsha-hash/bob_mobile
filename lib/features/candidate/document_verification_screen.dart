import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../document_review/document_review_screen.dart';
import '../../models/candidate_model.dart';

class CandidateDocumentScreen extends StatefulWidget {
  final CandidateModel candidate;

  const CandidateDocumentScreen({
    super.key,
    required this.candidate,
  });

  @override
  State<CandidateDocumentScreen> createState() =>
      _CandidateDocumentScreenState();
}

class _CandidateDocumentScreenState
    extends State<CandidateDocumentScreen> {
  List documents = [];
  String status = "In Progress";
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadDocuments();
  }

  Future<void> loadDocuments() async {
    final response =
    await rootBundle.loadString('assets/data/documents.json');

    final data = json.decode(response);

    final candidateData = data[widget.candidate.id];

    setState(() {
      documents = candidateData?["documents"] ?? [];
      status = candidateData?["status"] ?? "In Progress";
      isLoading = false;
    });
  }

  IconData getIcon(String iconName) {
    switch (iconName) {
      case "description":
        return Icons.description;
      case "verified_user":
        return Icons.verified_user;
      case "school":
        return Icons.school;
      case "work":
        return Icons.work;
      case "account_balance":
        return Icons.account_balance;
      case "assignment":
        return Icons.assignment;
      default:
        return Icons.insert_drive_file;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      body: Column(
        children: [
          _header(),
          _backRow(),
          _candidateNavigationRow(),
          const SizedBox(height: 12),
          _candidateCard(),
          const SizedBox(height: 16),
          Expanded(child: _documentsList()),
        ],
      ),
    );
  }

  // HEADER
  Widget _header() {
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
      child: const Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundImage: AssetImage('assets/profile.jpg'),
          ),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Hi, Srinivas V",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold)),
              SizedBox(height: 4),
              Text("Zonal HR Manager",
                  style: TextStyle(
                      color: Colors.white70, fontSize: 11)),
            ],
          ),
          Spacer(),
          Icon(Icons.menu, color: Colors.white),
        ],
      ),
    );
  }

  Widget _backRow() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "< Back to Candidates List",
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey,
            ),
          ),
        ),
      ),
    );
  }

  Widget _candidateNavigationRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: const Color(0xFFFF7043),
            child: Text(
              widget.candidate.name.substring(0, 2).toUpperCase(),
              style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
          ),
          const SizedBox(width: 8),
          Text(widget.candidate.name,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600)),
          const Spacer(),
          Container(
            height: 34,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F4FA),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFE0E6F0)),
            ),
            child: const Row(
              children: [
                Icon(Icons.chevron_left,
                    size: 18, color: Color(0xFF022E7E)),
                SizedBox(width: 6),
                Icon(Icons.chevron_right,
                    size: 18, color: Color(0xFF022E7E)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _candidateCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFF4B5EA9),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Image.asset('assets/profile.jpg',
                    height: 84, width: 62),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(widget.candidate.name,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.bold)),
                      Text(widget.candidate.role,
                          style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13)),
                      const SizedBox(height: 6),
                      Text("ID: CAND - ${widget.candidate.id}",
                          style: const TextStyle(
                              color: Colors.white60,
                              fontSize: 11)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Container(
              padding:
              const EdgeInsets.symmetric(vertical: 15),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment:
                MainAxisAlignment.center,
                children: [
                  const Text("APPLICATION STATUS",
                      style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(width: 8),
                  Icon(
                    status == "Verified"
                        ? Icons.verified
                        : Icons.access_time,
                    color: status == "Verified"
                        ? Colors.green
                        : Colors.orangeAccent,
                    size: 20,
                  ),
                  const SizedBox(width: 4),
                  Text(status,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _documentsList() {
    if (isLoading) {
      return const Center(
          child: CircularProgressIndicator());
    }

    return ListView.builder(
      padding:
      const EdgeInsets.symmetric(horizontal: 16),
      itemCount: documents.length,
      itemBuilder: (context, index) {
        final doc = documents[index];

        return Container(
          margin:
          const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
            BorderRadius.circular(18),
            border: Border.all(
                color: const Color(0xFFEAF0F8)),
          ),
          child: Row(
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF2FF),
                  borderRadius:
                  BorderRadius.circular(14),
                ),
                child: Icon(
                  getIcon(doc["icon"]),
                  color: const Color(0xFF022E7E),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(doc["title"],
                        style: const TextStyle(
                            fontWeight:
                            FontWeight.w600,
                            fontSize: 15)),
                    const SizedBox(height: 4),
                    Text(doc["file"],
                        style: const TextStyle(
                            fontSize: 12,
                            color:
                            Colors.blueGrey)),
                  ],
                ),
              ),
              OutlinedButton(
                onPressed: () async {
                  final result =
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          DocumentReviewScreen(
                            title: doc["title"],
                            fileName: doc["file"],
                          ),
                    ),
                  );

                  if (result == true) {
                    setState(() {
                      status = "Verified";
                    });
                  }
                },
                child: const Text("Review"),
              )
            ],
          ),
        );
      },
    );
  }
}
