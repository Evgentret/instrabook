//service.dart
enum ServiceType {
  ski,
  snowboard,
}

class Service {
  final String id;
  final String name;
  final String description;
  final ServiceType type;
  final String style; // beginner, carving, freestyle, etc.
  final Map<Duration, double> pricing; // Duration -> Price
  final int minDuration; // in minutes
  final int maxDuration; // in minutes

  Service({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.style,
    required this.pricing,
    required this.minDuration,
    required this.maxDuration,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    final pricingMap = <Duration, double>{};
    if (json['pricing'] != null) {
      (json['pricing'] as Map).forEach((key, value) {
        pricingMap[Duration(minutes: int.parse(key))] = value.toDouble();
      });
    }

    return Service(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      type: ServiceType.values.firstWhere(
            (e) => e.toString() == 'ServiceType.${json['type']}',
        orElse: () => ServiceType.ski,
      ),
      style: json['style'] ?? 'beginner',
      pricing: pricingMap,
      minDuration: json['minDuration'] ?? 60,
      maxDuration: json['maxDuration'] ?? 480,
    );
  }

  Map<String, dynamic> toJson() {
    final pricingMap = <String, double>{};
    pricing.forEach((key, value) {
      pricingMap[key.inMinutes.toString()] = value;
    });

    return {
      'id': id,
      'name': name,
      'description': description,
      'type': type.toString().split('.').last,
      'style': style,
      'pricing': pricingMap,
      'minDuration': minDuration,
      'maxDuration': maxDuration,
    };
  }

  double getPriceForDuration(Duration duration) {
    return pricing[duration] ?? 0.0;
  }
}