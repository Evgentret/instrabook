//booking.dart
class Booking {
  final String id;
  final String instructorId;
  final String serviceId;
  final DateTime startTime;
  final DateTime endTime;
  final double amount;
  final String status; // pending, confirmed, cancelled
  final String? paymentId;
  final DateTime createdAt;

  Booking({
    required this.id,
    required this.instructorId,
    required this.serviceId,
    required this.startTime,
    required this.endTime,
    required this.amount,
    this.status = 'pending',
    this.paymentId,
    required this.createdAt,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'] ?? '',
      instructorId: json['instructorId'] ?? '',
      serviceId: json['serviceId'] ?? '',
      startTime: DateTime.parse(json['startTime']),
      endTime: DateTime.parse(json['endTime']),
      amount: (json['amount'] ?? 0).toDouble(),
      status: json['status'] ?? 'pending',
      paymentId: json['paymentId'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'instructorId': instructorId,
      'serviceId': serviceId,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'amount': amount,
      'status': status,
      'paymentId': paymentId,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}