class CountryModel {
  final String id;
  final String name;
  final String region;
  final int activeOutbreaks;
  final String riskRating;
  final List<String> pathogensPresent;

  CountryModel({
    required this.id,
    required this.name,
    required this.region,
    required this.activeOutbreaks,
    required this.riskRating,
    required this.pathogensPresent,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) => CountryModel(
    id: json['id'],
    name: json['name'],
    region: json['region'],
    activeOutbreaks: json['activeOutbreaks'],
    riskRating: json['riskRating'],
    pathogensPresent: List<String>.from(json['pathogensPresent'] ?? []),
  );
}
