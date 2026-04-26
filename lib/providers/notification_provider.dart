// lib/providers/notification_provider.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Model sederhana untuk Notifikasi
class AppNotification {
  final String title;
  final String message;
  final String time;
  final IconData icon;
  final Color iconColor;

  AppNotification({
    required this.title,
    required this.message,
    required this.time,
    required this.icon,
    required this.iconColor,
  });
}

class NotificationNotifier extends StateNotifier<List<AppNotification>> {
  NotificationNotifier() : super([
    // Notifikasi bawaan (Promo & Info)
    AppNotification(
      title: 'Promo Spesial Weekend 🍿',
      message: 'Dapatkan diskon 20% untuk paket Popcorn & Cola dengan menggunakan GoPay.',
      time: '2 jam yang lalu',
      icon: Icons.local_play,
      iconColor: Colors.orange,
    ),
    AppNotification(
      title: 'Film Baru Sedang Tayang',
      message: 'Film yang kamu tunggu-tunggu "Ayah, Ini Arahnya ke Mana, Ya?" sudah rilis. Pesan sekarang!',
      time: '1 hari yang lalu',
      icon: Icons.movie,
      iconColor: Colors.blue,
    ),
  ]);

  // Fungsi untuk menambah notifikasi baru (akan dipanggil saat bayar sukses)
  void addNotification(AppNotification notification) {
    state = [notification, ...state]; // Tambahkan ke urutan paling atas
  }
}

// Provider yang akan digunakan oleh UI
final notificationProvider = StateNotifierProvider<NotificationNotifier, List<AppNotification>>((ref) {
  return NotificationNotifier();
});