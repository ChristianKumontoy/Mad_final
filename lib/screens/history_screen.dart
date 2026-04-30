// lib/screens/history_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../providers/ticket_provider.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyTickets = ref.watch(ticketProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Riwayat Pesanan',
            style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          // Tombol Hapus Semua hanya muncul jika riwayat tidak kosong
          if (historyTickets.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep, color: Colors.red),
              onPressed: () {
                // Dialog Konfirmasi Hapus Semua
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Hapus Semua?'),
                    content: const Text(
                        'Semua riwayat pesanan akan dihapus permanen.'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: const Text('Batal'),
                      ),
                      TextButton(
                        onPressed: () {
                          ref.read(ticketProvider.notifier).clearAllHistory();
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Seluruh riwayat dibersihkan')),
                          );
                        },
                        child: const Text('Hapus',
                            style: TextStyle(color: Colors.red)),
                      ),
                    ],
                  ),
                );
              },
            )
        ],
      ),
      body: historyTickets.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.confirmation_number_outlined,
                      size: 80.sp, color: Colors.grey[300]),
                  SizedBox(height: 16.h),
                  Text('Belum ada riwayat pemesanan',
                      style: TextStyle(color: Colors.grey[600])),
                ],
              ),
            )
          : ListView.builder(
              padding: EdgeInsets.all(16.w),
              itemCount: historyTickets.length,
              itemBuilder: (context, index) {
                final ticket = historyTickets[index];

                // Widget Dismissible agar item bisa di-swipe untuk dihapus
                return Dismissible(
                  key: Key(ticket.id), // ID unik wajib ada untuk Dismissible
                  direction:
                      DismissDirection.endToStart, // Geser dari kanan ke kiri
                  background: Container(
                    margin: EdgeInsets.only(bottom: 16.h),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    alignment: Alignment.centerRight,
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (direction) {
                    // Panggil fungsi hapus tiket saat digeser full
                    ref.read(ticketProvider.notifier).deleteTicket(ticket.id);

                    // Tampilkan notifikasi kecil di bawah (opsional)
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text(
                              '${ticket.movieTitle} dihapus dari riwayat')),
                    );
                  },
                  child: Card(
                    color: const Color(0xFF1E1E1E),
                    margin: EdgeInsets.only(bottom: 16.h),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r)),
                    elevation: 2,
                    child: ListTile(
                      onTap: () {
                        context.push('/ticket', extra: ticket);
                      },
                      contentPadding: EdgeInsets.all(12.w),
                      leading: Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: const Icon(Icons.movie, color: Colors.blue),
                      ),
                      title: Text(
                        ticket.movieTitle,
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14.sp),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(ticket.theaterName,
                              style: TextStyle(fontSize: 12.sp)),
                          Text(
                            DateFormat('dd MMM yyyy, HH:mm')
                                .format(ticket.dateTime),
                            style:
                                TextStyle(fontSize: 11.sp, color: Colors.grey),
                          ),
                        ],
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '${ticket.seats.length} Tiket',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF47A8F5)),
                          ),
                          Text(
                            ticket.seats.join(', '),
                            style:
                                TextStyle(fontSize: 10.sp, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
