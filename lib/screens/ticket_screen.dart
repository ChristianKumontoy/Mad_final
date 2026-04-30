import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../providers/movie_provider.dart'; 
import '../providers/seat_provider.dart';
import '../models/ticket_model.dart';

class TicketScreen extends ConsumerWidget {
  final Ticket? ticket;

  const TicketScreen({super.key, this.ticket});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool isFromHistory = ticket != null;

    final String movieTitle;
    final List<String> seats;
    final String theaterName;
    final String qrData;
    final String dateString;
    final String timeString;

    if (isFromHistory) {
      movieTitle = ticket!.movieTitle;
      seats = ticket!.seats;
      theaterName = ticket!.theaterName;
      qrData = ticket!.qrCodeData;
      dateString = DateFormat('dd MMM yyyy').format(ticket!.dateTime);
      timeString = DateFormat('HH:mm').format(ticket!.dateTime);
    } else {
      final selectedMovie = ref.watch(selectedMovieProvider);
      final selectedSeats = ref.watch(seatProvider);
      movieTitle = selectedMovie?.title ?? 'Film Tidak Diketahui';
      seats = selectedSeats.toList()..sort();
      theaterName = 'Grand Mall XXI • Cinema 1';
      qrData = 'TICKET-ABC-123456';
      dateString = '25 Apr';
      timeString = '19:00';
    }

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('E-Tiket Saya', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            if (!isFromHistory) {
              ref.read(seatProvider.notifier).clearSeats();
            }
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/home');
            }
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Container(
                width: 300.w,
                margin: EdgeInsets.only(top: 40.h, bottom: 20.h),
                padding: EdgeInsets.all(24.w),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(20.r),
                  boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 10)],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      movieTitle, 
                      style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 8.h),
                    Text(theaterName, style: TextStyle(color: Colors.grey[400])),
                    SizedBox(height: 20.h),
                    
                    QrImageView(
                      data: qrData,
                      version: QrVersions.auto,
                      size: 200.w,
                      backgroundColor: Colors.white,
                    ),
                    
                    SizedBox(height: 20.h),
                    const Divider(),
                    SizedBox(height: 10.h),
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildInfoColumn('Tanggal', dateString),
                        _buildInfoColumn('Jam', timeString),
                        _buildInfoColumn('Kursi', seats.join(', ')), 
                      ],
                    ),
                    SizedBox(height: 24.h),
                    
                    Container(
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2C2C2C),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        'Tunjukkan QR Code ini ke petugas bioskop',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 11.sp, color: Colors.orange[200]),
                      ),
                    ),
                  ],
                ),
              ),
              if (!isFromHistory)
                SizedBox(
                  width: 300.w,
                  height: 50.h,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF47A8F5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    onPressed: () {
                      ref.read(seatProvider.notifier).clearSeats();
                      context.go('/home');
                    },
                    child: Text(
                      'Kembali ke Beranda',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoColumn(String label, String value) {
    return Column(
      children: [
        Text(label, style: TextStyle(fontSize: 12.sp, color: Colors.grey[400])),
        SizedBox(height: 4.h),
        Text(value, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: Colors.white)),
      ],
    );
  }
}