import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import '../widgets/custom_drawer.dart';
import '../utils/colors.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String _name = 'Leen AlKayyali';
  String _email = 'leen@example.com';
  File? _profileImage;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  void _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _name = prefs.getString('name') ?? 'Leen AlKayyali';
      _email = prefs.getString('email') ?? 'leen@example.com';
      String? path = prefs.getString('profileImage');
      if (path != null) _profileImage = File(path);
    });
  }

  ImageProvider get displayedImage =>
      _profileImage != null ? FileImage(_profileImage!) : const AssetImage('assets/images/profile.jpg');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      appBar: AppBar(
        title: Text(
          'Profile',
          style: GoogleFonts.montserrat(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: customColor,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(radius: 60, backgroundImage: displayedImage),
            const SizedBox(height: 20),
            Text(_name,
                style: GoogleFonts.montserrat(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                )),
            const SizedBox(height: 10),
            Text(_email,
                style: GoogleFonts.roboto(
                  fontSize: 16,
                  color: Colors.grey,
                )),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: customColor,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              ),
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const EditProfilePage()),
                );
                _loadProfile();
              },
              child: Text('Edit Profile',
                  style: GoogleFonts.roboto(
                      fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}

/// صفحة تعديل الملف الشخصي
class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  File? _profileImage;
  File? _newImage;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  void _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    _nameController.text = prefs.getString('name') ?? '';
    _emailController.text = prefs.getString('email') ?? '';
    String? path = prefs.getString('profileImage');
    if (path != null) _profileImage = File(path);
    setState(() {});
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _newImage = File(picked.path);
      });
    }
  }

  void _resetImage() {
    setState(() {
      _profileImage = null;
      _newImage = null;
    });
  }

  void _saveProfile() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', _nameController.text);
    await prefs.setString('email', _emailController.text);
    if (_newImage != null) {
      await prefs.setString('profileImage', _newImage!.path);
    } else if (_profileImage == null) {
      await prefs.remove('profileImage');
    }
    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile Saved')));

    Navigator.pop(context); // إغلاق صفحة التعديل والرجوع
  }

  ImageProvider get displayedImage =>
      _newImage != null ? FileImage(_newImage!) :
      _profileImage != null ? FileImage(_profileImage!) :
      const AssetImage('assets/images/profile.jpg');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Edit Profile',
          style: GoogleFonts.montserrat(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: CircleAvatar(
                radius: 60,
                backgroundColor: (_newImage == null && _profileImage == null) ? Colors.grey[300] : Colors.transparent,
                backgroundImage: displayedImage,
                child: (_profileImage == null && _newImage == null)
                    ? const Icon(Icons.camera_alt, size: 40, color: Colors.white70)
                    : null,
              ),
            ),
            TextButton(
              onPressed: _resetImage,
              child: Text('Reset to Default Image',
                  style: GoogleFonts.roboto(fontSize: 14, color: Colors.blue)),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Name',
                labelStyle: GoogleFonts.roboto(),
                prefixIcon: const Icon(Icons.person),
                border: const OutlineInputBorder(),
              ),
              style: GoogleFonts.roboto(),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                labelStyle: GoogleFonts.roboto(),
                prefixIcon: const Icon(Icons.email),
                border: const OutlineInputBorder(),
              ),
              style: GoogleFonts.roboto(),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: customColor,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              ),
              onPressed: _saveProfile,
              child: Text('Save Profile',
                  style: GoogleFonts.roboto(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
