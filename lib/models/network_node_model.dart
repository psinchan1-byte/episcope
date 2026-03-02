class NetworkNodeModel {
  final String id;
  final String label;
  final String type; // Host, Pathogen, Location
  final List<String> connections; // IDs of other nodes
  final double weight;
  final String metadata;

  NetworkNodeModel({
    required this.id,
    required this.label,
    required this.type,
    required this.connections,
    required this.weight,
    required this.metadata,
  });

  factory NetworkNodeModel.fromJson(Map<String, dynamic> json) => NetworkNodeModel(
    id: json['id'],
    label: json['label'],
    type: json['type'],
    connections: List<String>.from(json['connections'] ?? []),
    weight: (json['weight'] ?? 1.0).toDouble(),
    metadata: json['metadata'] ?? '',
  );
}
