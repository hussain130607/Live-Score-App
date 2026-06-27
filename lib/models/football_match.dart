class FootballMatch {
  final String id;
  final String team1Name;
  final String team2Name;
  final int team1Score;
  final int team2Score;
  final bool isRunning;
  final String winnerTeam;

  FootballMatch({
    required this.id,
    required this.team1Name,
    required this.team2Name,
    required this.team1Score,
    required this.team2Score,
    required this.isRunning,
    required this.winnerTeam,
  });

  factory FootballMatch.fromJson(String id, Map<String, dynamic> json) {
    return FootballMatch(
      id: id,
      team1Name: json['team1_name'] ?? '',
      team2Name: json['team2_name'] ?? '',
      team1Score: json['team1_score'] ?? 0,
      team2Score: json['team2_score'] ?? 0,
      isRunning: json['is_running'] ?? false,
      winnerTeam: json['winner_team'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'team1_name': team1Name,
      'team2_name': team2Name,
      'team1_score': team1Score,
      'team2_score': team2Score,
      'is_running': isRunning,
      'winner_team': winnerTeam,
    };
  }
}
