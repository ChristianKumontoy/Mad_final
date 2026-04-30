import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:supabase_flutter/supabase_flutter.dart'; // Tambahkan import ini
import 'utils/app_router.dart';

// Ubah main() jadi asynchronous (tambah Future dan async)
Future<void> main() async {
  // Wajib ditambahkan agar engine Flutter siap sebelum inisialisasi Supabase
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");

  // Nyalakan koneksi ke Supabase
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

// ... (kode MainWrapper dan MyApp di bawahnya biarkan saja, tidak perlu diubah)

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // LayoutBuilder memungkinkan kita mendeteksi lebar layar Windows/Device
    // SEBELUM aplikasi di-render
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;

        // LOGIKA RESPONSIVE:
        // Jika layar lebar (> 600px), gunakan patokan ukuran layar Tablet (1024 x 768)
        // Jika layar kecil (HP), gunakan patokan ukuran standar HP (360 x 690)
        final designSize =
            screenWidth > 600 ? const Size(1024, 768) : const Size(360, 690);

        return ScreenUtilInit(
          designSize: designSize, // Otomatis berganti sesuai perangkat
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return MaterialApp.router(
              title: 'Aplikasi Tiket Film',
              theme: ThemeData(
                brightness: Brightness.dark,
                primaryColor: const Color(0xFF1C2541),
                scaffoldBackgroundColor: const Color(0xFF121212),
                appBarTheme: const AppBarTheme(
                  backgroundColor: Color(0xFF1E1E1E),
                  elevation: 0,
                  iconTheme: IconThemeData(color: Colors.white),
                  titleTextStyle: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
                textTheme: const TextTheme(
                  bodyLarge: TextStyle(color: Colors.white),
                  bodyMedium: TextStyle(color: Colors.white),
                ),
                colorScheme: const ColorScheme.dark(
                  primary: Color(0xFF47A8F5), // Blue accent
                  surface: Color(0xFF1E1E1E),
                ),
              ),
              routerConfig: goRouter,
              debugShowCheckedModeBanner: false,
            );
          },
        );
      },
    );
  }
}
