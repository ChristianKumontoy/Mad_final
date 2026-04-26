import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:go_router/go_router.dart';
import '../providers/movie_provider.dart'; 
import '../providers/seat_provider.dart';

class TicketScreen extends ConsumerWidget {
  const TicketScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedMovie = ref.watch(selectedMovieProvider);
    final selectedSeats = ref.watch(seatProvider);
    final movieTitle = selectedMovie?.title ?? 'Film Tidak Diketahui';

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('E-Tiket Saya', style: TextStyle(color: Colors.black)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            // Bersihkan keranjang kursi saat menutup tiket
            ref.read(seatProvider.notifier).clearSeats();
            context.go('/home');
          },
        ),
      ),
      // PERUBAHAN ADA DI SINI: Menambahkan SingleChildScrollView
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            width: 300.w,
            margin: EdgeInsets.symmetric(vertical: 40.h),
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.r),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  movieTitle, 
                  style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8.h),
                const Text('Grand Mall XXI • Cinema 1', style: TextStyle(color: Colors.grey)),
                SizedBox(height: 20.h),
                
                QrImageView(
                  data: 'TICKET-ABC-123456',
                  version: QrVersions.auto,
                  size: 200.w,
                ),
                
                SizedBox(height: 20.h),
                const Divider(),
                SizedBox(height: 10.h),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildInfoColumn('Tanggal', '25 Apr'),
                    _buildInfoColumn('Jam', '19:00'),
                    _buildInfoColumn('Kursi', (selectedSeats.toList()..sort()).join(', ')), 
                  ],
                ),
                SizedBox(height: 24.h),
                
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFAECE7),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    'Tunjukkan QR Code ini ke petugas bioskop',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11.sp, color: const Color(0xFF712B13)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoColumn(String label, String value) {
    return Column(
      children: [
        Text(label, style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
        SizedBox(height: 4.h),
        Text(value, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold)),
      ],
    );
  }
}