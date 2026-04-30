// lib/providers/movie_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/movie_model.dart';

final moviesProvider = FutureProvider<List<Movie>>((ref) async {
  final response = await Supabase.instance.client.from('movies').select();
  return (response as List).map((movieData) => Movie.fromJson(movieData)).toList();
});

final selectedMovieProvider = StateProvider<Movie?>((ref) => null);

// TAMBAHKAN BARIS INI: Provider untuk menyimpan teks pencarian
final searchQueryProvider = StateProvider<String>((ref) => '');

// Provider untuk menyimpan jam tayang yang dipilih
final selectedShowtimeProvider = StateProvider<DateTime?>((ref) => null);
