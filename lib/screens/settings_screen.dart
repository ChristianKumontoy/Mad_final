import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  String? _currentAvatarUrl;
  XFile? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    final user = Supabase.instance.client.auth.currentUser;
    if (user != null) {
      _usernameController.text =
          user.userMetadata?['username'] as String? ?? '';
      _currentAvatarUrl = user.userMetadata?['avatar_url'] as String?;
    }
  }

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImage = image;
      });
    }
  }

  Future<void> _saveChanges() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final updates = <String, dynamic>{};

      final username = _usernameController.text.trim();
      final password = _passwordController.text.trim();

      if (username.isNotEmpty) {
        updates['username'] = username;
      }

      // Upload image to Supabase Storage if an image was selected
      if (_selectedImage != null) {
        try {
          final fileExt = _selectedImage!.name.split('.').last;
          final fileName = '${DateTime.now().millisecondsSinceEpoch}.$fileExt';
          final bytes = await _selectedImage!.readAsBytes();

          // Upload ke bucket bernama 'avatars'
          await Supabase.instance.client.storage
              .from('avatars')
              .uploadBinary(fileName, bytes);

          // Dapatkan public URL
          final imageUrl = Supabase.instance.client.storage
              .from('avatars')
              .getPublicUrl(fileName);

          updates['avatar_url'] = imageUrl;
        } catch (storageError) {
          throw Exception(
              "Gagal mengunggah foto. Pastikan Anda sudah membuat Storage Bucket bernama 'avatars' di Supabase dan diset Public. Error: $storageError");
        }
      }

      // Update metadata (Username & Photo URL)
      if (updates.isNotEmpty) {
        await Supabase.instance.client.auth.updateUser(
          UserAttributes(data: updates),
        );
      }

      // Update password if provided
      if (password.isNotEmpty) {
        await Supabase.instance.client.auth.updateUser(
          UserAttributes(password: password),
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profil berhasil diperbarui')),
        );
        context.pop(true); // Return true to signal a refresh is needed
      }
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message)),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Terjadi kesalahan: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Pengaturan', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 50.r,
                    backgroundColor: Colors.blue.withOpacity(0.1),
                    backgroundImage: _selectedImage != null
                        // Jika ada foto yang baru dipilih
                        ? MemoryImage(
                                File(_selectedImage!.path).readAsBytesSync())
                            as ImageProvider
                        // Jika tidak ada foto baru tapi ada foto lama dari internet
                        : (_currentAvatarUrl != null &&
                                _currentAvatarUrl!.isNotEmpty
                            ? NetworkImage(_currentAvatarUrl!)
                            : null),
                    child: (_selectedImage == null &&
                            (_currentAvatarUrl == null ||
                                _currentAvatarUrl!.isEmpty))
                        ? Icon(Icons.person, size: 50.r, color: Colors.blue)
                        : null,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: const BoxDecoration(
                          color: Color(0xFF47A8F5),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.camera_alt,
                            color: Colors.white, size: 18.sp),
                      ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 32.h),
            Text(
              'Ubah Profil',
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            SizedBox(height: 24.h),
            TextField(
              controller: _usernameController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'Username',
                labelStyle: TextStyle(color: Colors.grey[400]),
                prefixIcon: const Icon(Icons.person_outline, color: Colors.white70),
                filled: true,
                fillColor: const Color(0xFF1E1E1E),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            SizedBox(height: 32.h),
            Text(
              'Ubah Keamanan',
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            SizedBox(height: 24.h),
            TextField(
              controller: _passwordController,
              obscureText: true,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'Password Baru',
                hintText: 'Kosongkan jika tidak ingin mengubah',
                labelStyle: TextStyle(color: Colors.grey[400]),
                hintStyle: TextStyle(color: Colors.grey[500]),
                prefixIcon: const Icon(Icons.lock_outline, color: Colors.white70),
                filled: true,
                fillColor: const Color(0xFF1E1E1E),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            SizedBox(height: 48.h),
            SizedBox(
              width: double.infinity,
              height: 50.h,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _saveChanges,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF47A8F5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                        'Simpan Perubahan',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
