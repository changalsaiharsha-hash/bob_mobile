class CandidateStats {
  static int totalCandidates = 18;
  static int verified = 0;
  static int pendingReview = 18;
  static int actionRequired = 0;

  static void verifyCandidate() {
    if (pendingReview > 0) {
      totalCandidates--;
      pendingReview--;
      verified++;
    }
  }

  static void reset() {
    totalCandidates = 18;
    verified = 0;
    pendingReview = 18;
    actionRequired = 0;
  }
}
