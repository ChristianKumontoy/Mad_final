import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // Wajib import Riverpod
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../models/movie_model.dart';
import '../widgets/movie_card.dart';
import '../providers/movie_provider.dart'; // Import provider kita

// UBAH DARI StatelessWidget MENJADI ConsumerWidget
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. Pantau teks pencarian yang diketik user
    final searchQuery = ref.watch(searchQueryProvider).toLowerCase();

    // 2. Ambil list movies dari supabase
    final moviesAsyncValue = ref.watch(moviesProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Lokasi Anda',
              style: TextStyle(fontSize: 12.sp, color: Colors.grey),
            ),
            Row(
              children: [
                Icon(Icons.location_on, color: Colors.red, size: 16.sp),
                SizedBox(width: 4.w),
                Text(
                  'Manado, Indonesia',
                  style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.history, color: Colors.black, size: 24.sp),
            onPressed: () {
              context.push('/history');
            },
          ),
          IconButton(
            icon: Icon(Icons.notifications_none,
                color: Colors.black, size: 24.sp),
            onPressed: () {
              context.push('/notifications');
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Kolom Pencarian (Search Bar)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: TextField(
                  // 3. Setiap kali user mengetik, simpan teksnya ke Provider
                  onChanged: (value) {
                    ref.read(searchQueryProvider.notifier).state = value;
                  },
                  decoration: const InputDecoration(
                    icon: Icon(Icons.search, color: Colors.grey),
                    hintText: 'Cari film...',
                    border: InputBorder.none,
                  ),
                ),
              ),
              SizedBox(height: 24.h),

              // Judul Section
              Text(
                'Sedang Tayang',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16.h),

              // Daftar Film (Menggunakan moviesAsyncValue)
              SizedBox(
                height: 260.h,
                child: moviesAsyncValue.when(
                  data: (movies) {
                    final filteredMovies = movies.where((movie) {
                      return movie.title.toLowerCase().contains(searchQuery);
                    }).toList();

                    if (filteredMovies.isEmpty) {
                      return Center(
                        child: Text(
                          'Film tidak ditemukan 😔',
                          style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                        ),
                      );
                    }

                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: filteredMovies.length,
                      itemBuilder: (context, index) {
                        final movie = filteredMovies[index];
                        return MovieCard(
                          movie: movie,
                          onTap: () {
                            ref.read(searchQueryProvider.notifier).state = '';
                            ref.read(selectedMovieProvider.notifier).state = movie;
                            context.push('/detail/${movie.id}');
                          },
                        );
                      },
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (error, stack) => Center(
                    child: Text('Gagal memuat film: $error'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
