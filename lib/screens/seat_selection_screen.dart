// lib/screens/seat_selection_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../providers/seat_provider.dart';
import '../providers/ticket_provider.dart';
import '../providers/movie_provider.dart';

class SeatSelectionScreen extends ConsumerWidget {
  const SeatSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Pantau perubahan data kursi yang dipilih
    final selectedSeats = ref.watch(seatProvider);
    final selectedMovie = ref.watch(selectedMovieProvider);
    final historyTickets = ref.watch(ticketProvider);
    final selectedShowtime = ref.watch(selectedShowtimeProvider);

    const int rows = 8;
    const int cols = 8;

    // Ambil kursi yang sudah dibeli dari riwayat tiket untuk film ini & jadwal ini
    final List<String> bookedSeatsForMovie = historyTickets
        .where((ticket) => 
            ticket.movieTitle == selectedMovie?.title &&
            (selectedShowtime == null || ticket.dateTime.isAtSameMomentAs(selectedShowtime)))
        .expand((ticket) => ticket.seats)
        .toList();

    // Simulasi kursi yang sudah dibeli orang lain + kursi yang sudah kita beli
    final List<String> soldSeats = ['C4', 'C5', 'F6', ...bookedSeatsForMovie];

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Pilih Kursi', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            // Layar Bioskop
            Container(
              margin: EdgeInsets.only(bottom: 30.h),
              height: 40.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.withOpacity(0.5), Colors.transparent],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.vertical(top: Radius.circular(50.r)),
              ),
              alignment: Alignment.topCenter,
              child: Text('LAYAR',
                  style:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 12.sp, color: Colors.white)),
            ),

            // Grid Kursi
            Expanded(
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: cols,
                  crossAxisSpacing: 8.w,
                  mainAxisSpacing: 8.h,
                ),
                itemCount: rows * cols,
                itemBuilder: (context, index) {
                  int row = index ~/ cols;
                  int col = index % cols;
                  String seatId = '${String.fromCharCode(65 + row)}${col + 1}';

                  bool isSold = soldSeats.contains(seatId);
                  bool isSelected = selectedSeats.contains(seatId);

                  // Penentuan warna kursi berdasarkan state
                  Color seatColor = const Color(0xFF2C2C2C); // Tersedia
                  if (isSold) {
                    seatColor = Colors.red[900]!; // Terjual
                  } else if (isSelected)
                    seatColor = const Color(0xFF47A8F5); // Dipilih

                  return GestureDetector(
                    onTap: () {
                      if (!isSold) {
                        // Memanggil fungsi toggleSeat di provider
                        ref.read(seatProvider.notifier).toggleSeat(seatId);
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: seatColor,
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        seatId,
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: isSelected || isSold ? Colors.white : Colors.grey[400],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Keterangan Warna (Legend)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildLegendItem(const Color(0xFF2C2C2C), 'Tersedia'),
                _buildLegendItem(const Color(0xFF47A8F5), 'Dipilih'),
                _buildLegendItem(Colors.red[900]!, 'Terjual'),
              ],
            ),
            SizedBox(height: 20.h),

            // Tombol Konfirmasi
            SizedBox(
              width: double.infinity,
              height: 50.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF47A8F5),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r)),
                ),
                onPressed: selectedSeats.isEmpty
                    ? null
                    : () {
                        // Kita tidak perlu lagi membawa data kursi melalui router,
                        // karena Halaman Pembayaran bisa membaca langsung dari Riverpod
                        context.push('/payment');
                      },
                child: Text(
                  'Beli ${selectedSeats.length} Tiket',
                  style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      children: [
        Container(
            width: 16.w,
            height: 16.w,
            decoration: BoxDecoration(
                color: color, borderRadius: BorderRadius.circular(4.r))),
        SizedBox(width: 8.w),
        Text(label, style: TextStyle(fontSize: 12.sp, color: Colors.white)),
      ],
    );
  }
}
