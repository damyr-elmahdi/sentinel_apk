/// A badge holder currently present inside a zone (from `Zone.presentBadges`).
class Presence {
  const Presence({
    required this.badgeId,
    required this.holderName,
    required this.since,
  });

  factory Presence.fromJson(Map<String, dynamic> json) => Presence(
        badgeId: json['badgeId'] as String,
        holderName: json['holderName'] as String,
        since: DateTime.parse(json['since'] as String),
      );

  final String badgeId;
  final String holderName;
  final DateTime since;
}
