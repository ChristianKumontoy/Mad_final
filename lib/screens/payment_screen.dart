import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../providers/seat_provider.dart';
import '../providers/ticket_provider.dart';
import '../providers/movie_provider.dart'; // Import provider film
import '../models/ticket_model.dart';
import '../providers/notification_provider.dart';

class PaymentScreen extends ConsumerWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedSeats = ref.watch(seatProvider);
    final selectedMovie = ref.watch(selectedMovieProvider); // Tarik data film
    final selectedShowtime = ref.watch(selectedShowtimeProvider) ?? DateTime.now(); // Tarik jadwal

    // Ambil judulnya secara dinamis
    final String movieTitle = selectedMovie?.title ?? 'Film Tidak Diketahui';
    final String showtimeStr = DateFormat('dd MMM yyyy, HH:mm').format(selectedShowtime);
    const int pricePerSeat = 50000;
    int totalPrice = selectedSeats.length * pricePerSeat;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Ringkasan Order', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailRow('Film', movieTitle), // Gunakan variabel dinamis
            _buildDetailRow('Bioskop', 'Grand Mall XXI'),
            _buildDetailRow('Jadwal', showtimeStr),
            _buildDetailRow('Kursi', (selectedSeats.toList()..sort()).join(', ')),
            const Divider(),
            _buildDetailRow('Harga Tiket', 'Rp ${NumberFormat('#,###', 'id_ID').format(pricePerSeat)} x ${selectedSeats.length}'),
            _buildDetailRow('Biaya Layanan', 'Rp 2.000'),
            const Divider(),
            _buildDetailRow('Total Bayar', 'Rp ${NumberFormat('#,###', 'id_ID').format(totalPrice + 2000)}', isTotal: true),
            
            const Spacer(),
            
            SizedBox(
              width: double.infinity,
              height: 50.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF47A8F5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                ),
                onPressed: () {
                  final newTicket = Ticket(
                    id: 'TIX-${DateTime.now().millisecondsSinceEpoch}',
                    movieTitle: movieTitle,
                    theaterName: 'Grand Mall XXI',
                    dateTime: selectedShowtime,
                    seats: selectedSeats.toList()..sort(),
                    totalPrice: totalPrice + 2000,
                    qrCodeData: 'QR-${DateTime.now().millisecondsSinceEpoch}',
                  );

                  // 1. Simpan Tiket
                  ref.read(ticketProvider.notifier).addTicket(newTicket);

                  // 2. KIRIM NOTIFIKASI PEMESANAN BERHASIL
                  ref.read(notificationProvider.notifier).addNotification(
                    AppNotification(
                      title: 'Pemesanan Berhasil! 🎉',
                      message: 'E-Tiket film $movieTitle sudah siap. Tunjukkan QR Code kepada petugas saat masuk studio.',
                      time: 'Baru saja',
                      icon: Icons.check_circle,
                      iconColor: Colors.green,
                    ),
                  );

                  // 3. Pindah ke Halaman E-Tiket
                  context.push('/ticket');
                },
                child: Text('Bayar Sekarang', style: TextStyle(color: Colors.white, fontSize: 16.sp)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 14.sp, color: Colors.grey[400])),
          Text(
            value,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
              color: isTotal ? const Color(0xFF47A8F5) : Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}