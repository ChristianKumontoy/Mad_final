// lib/providers/seat_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Notifier untuk mengelola daftar kursi yang dipilih (contoh: ['A1', 'B2'])
class SeatNotifier extends StateNotifier<List<String>> {
  SeatNotifier() : super([]);

  // Fungsi untuk memilih atau membatalkan pilihan kursi
  void toggleSeat(String seatId) {
    if (state.contains(seatId)) {
      // Jika kursi sudah ada di state, hapus (batal pilih)
      state = state.where((seat) => seat != seatId).toList();
    } else {
      // Jika belum ada, tambahkan ke dalam state
      state = [...state, seatId];
    }
  }

  // Fungsi untuk mengosongkan pilihan (misal: setelah pembayaran berhasil)
  void clearSeats() {
    state = [];
  }
}

// Provider yang akan diakses oleh UI
final seatProvider = StateNotifierProvider<SeatNotifier, List<String>>((ref) {
  return SeatNotifier();
});
