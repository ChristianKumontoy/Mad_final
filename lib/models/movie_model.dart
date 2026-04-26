// lib/models/movie_model.dart

class Movie {
  final String id;
  final String title;
  final String posterUrl;
  final String synopsis;
  final double rating;
  final List<String> genres;
  final int durationMinutes;

  Movie({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.synopsis,
    required this.rating,
    required this.genres,
    required this.durationMinutes,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      posterUrl: json['posterUrl'] ?? '',
      synopsis: json['synopsis'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      genres: List<String>.from(json['genres'] ?? []),
      durationMinutes: json['durationMinutes'] ?? 0,
    );
  }
}

// Data Dummy dengan gambar placeholder yang aktif
final List<Movie> dummyMovies = [
  Movie(
    id: '1',
    title: 'Ayah, Ini Arahnya ke Mana, Ya?',
    posterUrl: 'https://www.jadwalnonton.com/data/images/movies/2026/Poster-Ayah-Ini-Arahnya-kemana-b_300x450.webp', 
    synopsis: 'Seorang anak perempuan tumbuh serumah dengan ayah yang selalu ada namun tak pernah benar-benar hadir, ketika krisis keluarga memaksanya menanggung beban orang dewasa, ia harus belajar hidup tanpa arah yang seharusnya datang dari sosok yang paling ia rindukan ayahnya sendiri. Dira (Mawar De Jongh) dan Darin (Rey Bong) tumbuh di bawah atap “Soto Bu Lia”: sebuah rumah warung yang tampak akrab dari luar tapi dipenuhi bisu kata-kata yang tak sempat diucap dan janji-janji yang selalu meleset. Yudi (Dwi Sasono) ada di sana, tapi kehadirannya tidak pernah memberi arah, Lia (Unique Priscilla) bekerja tanpa henti, menutupi utang dan luka keluarga agar tampak utuh untuk anak-anaknya. Kenangan awal mereka manis dan sederhana, namun di bawahnya tersimpan kekosongan yang menunggu pemicu. Segalanya berubah saat sebuah insiden dalam rumah, ledakan kompor yang brutal menghantam langsung rutinitas keluarga. Lia terluka parah, penopang utama rumah tangga runtuh. Lalu rumah menjadi rumah sakit darurat, dan beban biaya medis menjulang. Momen itu membuka pintu ke kerapuhan yang selama ini disembunyikan, utang yang menumpuk, ketidakpastian, dan kebenaran yang tak lagi bisa ditutup dengan senyum. Dari situ kehidupan keluarga yang semula berputar dalam kebiasaan dipercepat menjadi darurat, dan Dira ditarik ke garis depan perjuangan.',
    rating: 8.8,
    genres: ['Drama', 'Family'],
    durationMinutes: 103,
  ),
  Movie(
    id: '2',
    title: 'Dune: Part Three',
    posterUrl: 'https://www.jadwalnonton.com/data/images/movies/2026/Poster-dune-messiah-2026_300x450.webp',
    synopsis: 'Ini mengikuti Muad’dib, pewaris kekuatan yang tak terbayangkan, saat ia mewujudkan rencana kuno untuk menciptakan seorang penguasa super di antara manusia, bukan di langit.',
    rating: 0.0,
    genres: ['Action', 'Adventure', 'Drama', 'Sci-Fi', 'Thriller'],
    durationMinutes: 94,
  ),
  Movie(
    id: '3',
    title: 'Songko',
    posterUrl: 'https://www.jadwalnonton.com/data/images/movies/2026/Poster-songko-ne-w_300x450.webp',
    synopsis: 'Di akhir era 80an di tanah Minahasa, Manado, Mikha (Annette Edoarda) dan seluruh keluarganya terpaksa diusir keluar desa karena Helsye (Imelda Therinne), ibu tirinya dituduh sebagai jelmaan dari Songko. Songko merupakan sosok gaib berjubah hitam yang sudah lama meneror dan membunuh banyak gadis remaja di desa dengan cara menghisap darah mereka. Namun nyatanya, meski mereka sudah diasingkan ke luar desa, warga desa masih juga mendapat teror dari Songko.Siapakah Songko ini dan apa kaitannya dengan keluarga Mikha?',
    rating: 8.5,
    genres: ['Mystery', 'Horror'],
    durationMinutes: 108,
  ),
];