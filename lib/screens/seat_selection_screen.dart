// lib/screens/seat_selection_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../providers/seat_provider.dart';

class SeatSelectionScreen extends ConsumerWidget {
  const SeatSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Pantau perubahan data kursi yang dipilih
    final selectedSeats = ref.watch(seatProvider);

    const int rows = 8;
    const int cols = 8;

    // Simulasi kursi yang sudah dibeli orang lain dari database/API
    final List<String> soldSeats = ['C4', 'C5', 'F6'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pilih Kursi', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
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
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 12.sp)),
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
                  Color seatColor = Colors.grey[300]!; // Tersedia
                  if (isSold) {
                    seatColor = Colors.red[300]!; // Terjual
                  } else if (isSelected)
                    seatColor = const Color(0xFF3C3489); // Dipilih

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
                          color: isSelected ? Colors.white : Colors.black54,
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
                _buildLegendItem(Colors.grey[300]!, 'Tersedia'),
                _buildLegendItem(const Color(0xFF3C3489), 'Dipilih'),
                _buildLegendItem(Colors.red[300]!, 'Terjual'),
              ],
            ),
            SizedBox(height: 20.h),

            // Tombol Konfirmasi
            SizedBox(
              width: double.infinity,
              height: 50.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF633806),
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
        Text(label, style: TextStyle(fontSize: 12.sp)),
      ],
    );
  }
}
