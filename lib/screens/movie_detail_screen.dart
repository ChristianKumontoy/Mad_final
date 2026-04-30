import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/movie_model.dart';
import '../providers/movie_provider.dart'; // Import provider baru

class MovieDetailScreen extends ConsumerWidget {
  final String movieId;

  const MovieDetailScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedMovie = ref.watch(selectedMovieProvider);
    final moviesAsync = ref.watch(moviesProvider);

    final movie = selectedMovie ?? moviesAsync.value?.firstWhere(
      (m) => m.id == movieId,
    );

    if (movie == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400.h,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: CachedNetworkImage(
                imageUrl: movie.posterUrl,
                fit: BoxFit.cover,
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
              onPressed: () => context.pop(),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 20.sp),
                      SizedBox(width: 4.w),
                      Text(
                        '${movie.rating} • ${movie.durationMinutes} Menit',
                        style: TextStyle(fontSize: 14.sp, color: Colors.grey[400]),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Wrap(
                    spacing: 8.w,
                    children: movie.genres.map((genre) => Chip(
                      label: Text(genre, style: TextStyle(fontSize: 12.sp)),
                      backgroundColor: Colors.blue.withOpacity(0.1),
                      side: BorderSide.none,
                    )).toList(),
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    'Sinopsis',
                    style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    movie.synopsis,
                    style: TextStyle(fontSize: 14.sp, height: 1.5, color: Colors.grey[400]),
                  ),
                  SizedBox(height: 100.h),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: EdgeInsets.all(16.w),
        decoration: const BoxDecoration(
          color: Color(0xFF1E1E1E),
          boxShadow: [BoxShadow(color: Colors.black45, blurRadius: 10)],
        ),
        child: SizedBox(
          width: double.infinity,
          height: 50.h,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0C447C),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            onPressed: () {
              // SIMPAN DATA FILM KE PROVIDER SAAT TOMBOL DIKLIK
              ref.read(selectedMovieProvider.notifier).state = movie;
              context.push('/showtime');
            },
            child: Text(
              'Pilih Jadwal Tayang',
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}