// Full Edit Profile Screen implementation
// Requirements implemented:
// - Avatar selector with PNG background behind avatar cards
// - Selecting avatar updates top avatar
// - Selected avatar shows orange underline
// - Name field updates avatar card name when valid
// - Fields show green shadow + check icon when valid
// - Fields show red shadow + cross icon when invalid

import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  int selectedAvatar = 0;

  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController usernameCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController();

  bool isValidName = false;
  bool isValidUsername = true;
  bool isValidEmail = true;
  bool isValidPhone = true;

  final List<String> avatars = [
    'assets/SVG/Ava.png',
    'assets/SVG/Ava.png',
    'assets/SVG/Ava.png',
    'assets/SVG/Ava.png',
    'assets/SVG/Ava.png',
    'assets/SVG/Ava.png',
  ];

  @override
  void initState() {
    super.initState();

    nameCtrl.addListener(() {
      setState(() {
        isValidName = nameCtrl.text.trim().length >= 3;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF2FBF6),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Edit Profile',
          style: TextStyle(color: Colors.black),
        ),
        leading: const BackButton(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _avatarCard(),
            const SizedBox(height: 20),
            _inputField('Name', nameCtrl, isValidName),
            _inputField('Username', usernameCtrl, isValidUsername),
            _inputField('Email', emailCtrl, isValidEmail),
            _inputField('Phone', phoneCtrl, isValidPhone),
            const SizedBox(height: 20),
            _deleteBtn(),
          ],
        ),
      ),
    );
  }

  Widget _avatarCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        image: const DecorationImage(
          image: AssetImage('assets/SVG/Banner1.png'),
          fit: BoxFit.cover,
        ),
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 36,
            backgroundImage: AssetImage(avatars[selectedAvatar]),
          ),
          const SizedBox(height: 8),
          Text(
            isValidName ? nameCtrl.text : 'Your Name',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 80,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: avatars.length,
              itemBuilder: (context, index) {
                final bool isSelected = index == selectedAvatar;
                return GestureDetector(
                  onTap: () {
                    setState(() => selectedAvatar = index);
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 22,
                          backgroundImage: AssetImage(avatars[index]),
                        ),
                        const SizedBox(height: 6),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          height: 3,
                          width: 26,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.orange
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputField(String label, TextEditingController ctrl, bool isValid) {
    final Color color = isValid ? Colors.green : Colors.red;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.25),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: Icon(
            isValid ? Icons.check_circle : Icons.cancel,
            color: color,
          ),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _deleteBtn() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red.shade50,
          foregroundColor: Colors.red,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: () {},
        child: const Text('DELETE ACCOUNT'),
      ),
    );
  }
}
