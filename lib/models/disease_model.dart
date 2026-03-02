class DiseaseModel {
  final String id;
  final String name;
  final String type; // Virus, Bacteria, etc.
  final String fatalityRate;
  final int activeCases;
  final String transmissionNodeCount;
  final List<String> regionsImpacted;

  DiseaseModel({
    required this.id,
    required this.name,
    required this.type,
    required this.fatalityRate,
    required this.activeCases,
    required this.transmissionNodeCount,
    required this.regionsImpacted,
  });

  factory DiseaseModel.fromJson(Map<String, dynamic> json) => DiseaseModel(
    id: json['id'],
    name: json['name'],
    type: json['type'],
    fatalityRate: json['fatalityRate'],
    activeCases: json['activeCases'],
    transmissionNodeCount: json['transmissionNodeCount'],
    regionsImpacted: List<String>.from(json['regionsImpacted'] ?? []),
  );
}
