import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/movie_model.dart';
import '../widgets/movie_card.dart';
import '../providers/movie_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchQuery = ref.watch(searchQueryProvider).toLowerCase();
    final moviesAsyncValue = ref.watch(moviesProvider);

    // Get current user to display name
    final user = Supabase.instance.client.auth.currentUser;
    final username = user?.userMetadata?['username'] as String? ?? 'Guest';
    final avatarUrl = user?.userMetadata?['avatar_url'] as String?;

    return Scaffold(
      backgroundColor: const Color(0xFF121212), // Deep elegant dark background
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER SECTION (Elegant Gradient)
              Container(
                padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 32.h),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E1E1E), Color(0xFF121212)], // Sleek modern dark gradient
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(36.r),
                    bottomRight: Radius.circular(36.r),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0B132B).withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () => context.push('/profile'),
                              child: CircleAvatar(
                                radius: 20.r,
                                backgroundColor: Colors.white24,
                                backgroundImage: (avatarUrl != null && avatarUrl.isNotEmpty)
                                    ? NetworkImage(avatarUrl)
                                    : null,
                                child: (avatarUrl == null || avatarUrl.isEmpty)
                                    ? Icon(Icons.person, color: Colors.white, size: 20.sp)
                                    : null,
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Halo, $username!',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Icon(Icons.location_on, color: Colors.redAccent, size: 14.sp),
                                    SizedBox(width: 4.w),
                                    Text(
                                      'Manado, Indonesia',
                                      style: TextStyle(
                                        color: Colors.grey[300],
                                        fontSize: 12.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(Icons.history, color: Colors.white, size: 24.sp),
                              onPressed: () => context.push('/history'),
                            ),
                            IconButton(
                              icon: Icon(Icons.notifications_none, color: Colors.white, size: 24.sp),
                              onPressed: () => context.push('/notifications'),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 28.h),
                    // SEARCH BAR (Elegant & Soft)
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF2C2C2C),
                        borderRadius: BorderRadius.circular(16.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: TextField(
                        onChanged: (value) {
                          ref.read(searchQueryProvider.notifier).state = value;
                        },
                        style: TextStyle(fontSize: 14.sp, color: Colors.white),
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.search, color: Colors.grey[400], size: 22.sp),
                          hintText: 'Cari film atau bioskop...',
                          hintStyle: TextStyle(color: Colors.grey[500], fontSize: 14.sp),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16.r),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: const Color(0xFF2C2C2C),
                          contentPadding: EdgeInsets.symmetric(vertical: 16.h),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              // UPCOMING MOVIES BANNER (Carousel)
              SizedBox(height: 24.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  'Sedang Tayang',
                  style: TextStyle(
                    fontSize: 20.sp, 
                    fontWeight: FontWeight.w900, 
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              SizedBox(
                height: 160.h,
                child: moviesAsyncValue.when(
                  data: (movies) {
                    if (movies.isEmpty) return const SizedBox();
                    // Mengambil 3 film untuk Segera Tayang, bisa di-reverse agar berbeda dari Sedang Tayang
                    final upcomingMovies = movies.reversed.take(3).toList();
                    return PageView.builder(
                      controller: PageController(viewportFraction: 0.9),
                      itemCount: upcomingMovies.length,
                      itemBuilder: (context, index) {
                        final movie = upcomingMovies[index];
                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: 8.w),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E1E1E), // Solid dark background for elegant look
                            borderRadius: BorderRadius.circular(20.r),
                            border: Border.all(color: Colors.white10, width: 1),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              )
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20.r),
                            child: Row(
                              children: [
                                // Poster on the left to maintain aspect ratio
                                SizedBox(
                                  width: 115.w,
                                  height: double.infinity,
                                  child: CachedNetworkImage(
                                    imageUrl: movie.posterUrl,
                                    fit: BoxFit.cover,
                                    alignment: Alignment.center,
                                    placeholder: (context, url) => Container(color: const Color(0xFF2C2C2C)),
                                    errorWidget: (context, url, error) => Container(
                                      color: const Color(0xFF2C2C2C),
                                      child: const Center(child: Icon(Icons.error, color: Colors.grey)),
                                    ),
                                  ),
                                ),
                                // Gradient info section on the right
                                Expanded(
                                  child: Container(
                                    decoration: const BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [Color(0xFF2C2C2C), Color(0xFF1E1E1E)],
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                      ),
                                    ),
                                    padding: EdgeInsets.all(16.w),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          movie.title,
                                          style: TextStyle(
                                            color: Colors.white, 
                                            fontWeight: FontWeight.w800, 
                                            fontSize: 17.sp,
                                            height: 1.2,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(height: 8.h),
                                        Row(
                                          children: [
                                            Icon(Icons.star_rounded, color: const Color(0xFFFFC107), size: 16.sp),
                                            SizedBox(width: 4.w),
                                            Text(
                                              movie.rating.toString(),
                                              style: TextStyle(
                                                fontSize: 13.sp, 
                                                fontWeight: FontWeight.bold,
                                                color: Colors.grey[300]
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (error, stack) => const SizedBox(),
                ),
              ),

              // NOW PLAYING SECTION
              SizedBox(height: 36.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  'Sedang Tayang',
                  style: TextStyle(
                    fontSize: 20.sp, 
                    fontWeight: FontWeight.w900, 
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              
              // MOVIE LIST
              SizedBox(
                height: 280.h,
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
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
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
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/chatbot');
        },
        backgroundColor: const Color(0xFF2C2C2C),
        elevation: 6,
        child: const Icon(Icons.smart_toy, color: Colors.white),
      ),
    );
  }

}
