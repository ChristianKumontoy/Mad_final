// lib/providers/movie_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/movie_model.dart';

final selectedMovieProvider = StateProvider<Movie?>((ref) => null);

// TAMBAHKAN BARIS INI: Provider untuk menyimpan teks pencarian
final searchQueryProvider = StateProvider<String>((ref) => '');
