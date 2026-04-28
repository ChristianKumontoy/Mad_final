// lib/models/ticket_model.dart
import 'dart:convert';

class Ticket {
  final String id;
  final String movieTitle;
  final String theaterName;
  final DateTime dateTime;
  final List<String> seats;
  final int totalPrice;
  final String qrCodeData;

  Ticket({
    required this.id,
    required this.movieTitle,
    required this.theaterName,
    required this.dateTime,
    required this.seats,
    required this.totalPrice,
    required this.qrCodeData,
  });

  // Mengubah Object Ticket menjadi Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'movie_title': movieTitle,
      'theater_name': theaterName,
      'date_time': dateTime.toIso8601String(), 
      'seats': seats,
      'total_price': totalPrice,
      'qr_code_data': qrCodeData,
    };
  }

  // Mengubah Map kembali menjadi Object Ticket
  factory Ticket.fromMap(Map<String, dynamic> map) {
    return Ticket(
      id: map['id']?.toString() ?? '',
      movieTitle: map['movie_title'] ?? map['movieTitle'] ?? '',
      theaterName: map['theater_name'] ?? map['theaterName'] ?? '',
      dateTime: DateTime.parse(map['date_time'] ?? map['dateTime']),
      seats: List<String>.from(map['seats'] ?? []),
      totalPrice: (map['total_price'] ?? map['totalPrice'])?.toInt() ?? 0,
      qrCodeData: map['qr_code_data'] ?? map['qrCodeData'] ?? '',
    );
  }

  // Helper krusial yang dicari oleh provider (encode ke String JSON)
  String toJson() => json.encode(toMap());

  // Helper krusial yang dicari oleh provider (decode dari String JSON)
  factory Ticket.fromJson(String source) => Ticket.fromMap(json.decode(source));
}