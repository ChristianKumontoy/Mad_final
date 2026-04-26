import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'utils/app_router.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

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
        final designSize = screenWidth > 600 
            ? const Size(1024, 768) 
            : const Size(360, 690);

        return ScreenUtilInit(
          designSize: designSize, // Otomatis berganti sesuai perangkat
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return MaterialApp.router(
              title: 'Aplikasi Tiket Film',
              theme: ThemeData(
                primarySwatch: Colors.blue,
                scaffoldBackgroundColor: Colors.white,
                appBarTheme: const AppBarTheme(
                  backgroundColor: Colors.white,
                  elevation: 0,
                  iconTheme: IconThemeData(color: Colors.black),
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