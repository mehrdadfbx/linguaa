import 'package:flutter/material.dart';
import 'package:lingua/constants/app_colors.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  // کنترلرها
  final TextEditingController _nameController = TextEditingController(
    text: "Sobhan Rahimi",
  );
  final TextEditingController _usernameController = TextEditingController(
    text: "34356789",
  );
  final TextEditingController _emailController = TextEditingController(
    text: "uigimini@gmail.com",
  );
  final TextEditingController _phoneController = TextEditingController(
    text: "09199779889",
  );

  final List<String> avatars = [
    'assets/SVG/Ava1.png',
    'assets/SVG/Ava6.png',
    'assets/SVG/Ava2.png',
    'assets/SVG/Ava3.png',
    'assets/SVG/Ava4.png',
    'assets/SVG/Ava5.png',
  ];

  int mainAvatarIndex = 2;
  int selectedListIndex = 2;
  String displayedName = "Sobhan Rahimi";

  @override
  void initState() {
    super.initState();
    _nameController.addListener(() {
      setState(() {
        displayedName = _nameController.text;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      // استفاده از SingleChildScrollView برای اسکرول کل صفحه
      // یا اگر CustomScrollView می‌خواهید، ساختار پایین را داخل SliverToBoxAdapter بگذارید
      body: SingleChildScrollView(
        child: Stack(
          children: [
            // لایه ۱: تصویر پس‌زمینه (ثابت در بالا)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _buildBackgroundHeader(),
            ),

            // لایه ۲: محتوای اصلی (کارت + فیلدها)
            Column(
              children: [
                // این باکس فاصله ایجاد می‌کند تا کارت پایین‌تر بیاید و روی عکس بیفتد
                // با کم و زیاد کردن ارتفاع این باکس، محل قرارگیری کارت تنظیم می‌شود
                const SizedBox(height: 80),

                // کارت آواتار
                _buildAvatarCard(),

                const SizedBox(height: 80), // فاصله طبیعی بین کارت و فیلدها
                // بخش فیلدهای فرم
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    children: [
                      CustomTextField(
                        label: "Name",
                        controller: _nameController,
                        hint: "Your name",
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        label: "Username",
                        controller: _usernameController,
                        hint: "Username",
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        label: "Email",
                        controller: _emailController,
                        hint: "Email address",
                        isEmail: true,
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        label: "Phone",
                        controller: _phoneController,
                        hint: "Phone number",
                        isPhone: true,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 35),

                _buildDeleteButton(),

                const SizedBox(height: 40),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackgroundHeader() {
    return ClipPath(
      clipper: BottomInwardCurveClipper(),
      child: Container(
        height: 450, // ارتفاع عکس پس‌زمینه
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/SVG/Banner.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, Colors.black.withOpacity(0.3)],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAvatarCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.neutral0,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          // آواتار بزرگ انتخاب شده با دایره خاکستری در پشت
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(shape: BoxShape.circle),
                child: CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage(avatars[mainAvatarIndex]),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            displayedName.isEmpty ? "No Name" : displayedName,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 5),
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: avatars.length,
              itemBuilder: (context, index) {
                final isSelected = index == selectedListIndex;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedListIndex = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: const Color.fromARGB(
                            255,
                            255,
                            23,
                            23,
                          ),
                          backgroundImage: AssetImage(avatars[index]),
                        ),
                        const SizedBox(height: 4),
                        if (isSelected)
                          Container(
                            height: 3,
                            width: 20,
                            decoration: BoxDecoration(
                              color: Colors.orange,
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
          const SizedBox(height: 10),
          // دکمه تغییر آواتار با افکت فشار
          InkWell(
            onTap: () {
              setState(() {
                mainAvatarIndex = selectedListIndex;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Avatar Updated Successfully!")),
              );
            },
            borderRadius: BorderRadius.circular(30),
            child: Container(
              width: 200,
              height: 45,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
              ),
              child: Image.asset(
                'assets/SVG/Change_Avatar.png',
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeleteButton() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 24),
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.red.withOpacity(1),
            blurRadius: 0,
            offset: const Offset(0, 4),
            spreadRadius: 0,
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFFEBEE),
          foregroundColor: Colors.red,
          elevation: 0, // 👈 خیلی مهم
          shadowColor: Colors.transparent, // برای اطمینان
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: const Text(
          "DELETE ACCOUNT",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------
// کامپوننت فیلد ورودی (بدون تغییر)
// ----------------------------------------------------------------
class CustomTextField extends StatefulWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final bool isEmail;
  final bool isPhone;

  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    required this.hint,
    this.isEmail = false,
    this.isPhone = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool isValid = false;
  bool hasFocus = false;

  @override
  void initState() {
    super.initState();
    _checkValidation();
    widget.controller.addListener(_checkValidation);
  }

  void _checkValidation() {
    // چک کردن اینکه ویجت هنوز در درخت ویجت‌ها هست یا نه برای جلوگیری از خطا
    if (mounted) {
      setState(() {
        isValid = widget.controller.text.isNotEmpty;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final shadowColor = hasFocus
        ? const Color(0xFF4CAF50).withOpacity(0.9)
        : isValid
        ? const Color(0xFF4CAF50).withOpacity(0.9)
        : Colors.redAccent.withOpacity(0.2);

    final icon = isValid ? Icons.check : Icons.close;
    final iconColor = isValid ? const Color(0xFF4CAF50) : Colors.redAccent;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              _getIconForLabel(widget.label),
              size: 18,
              color: Colors.grey[600],
            ),
            const SizedBox(width: 8),
            Text(
              widget.label,
              style: TextStyle(
                color: Colors.grey[600],
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Focus(
          onFocusChange: (focus) {
            setState(() {
              hasFocus = focus;
            });
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: shadowColor,
                  blurRadius: 0,
                  offset: const Offset(0, 3),
                  spreadRadius: 0,
                ),
              ],
            ),
            child: TextField(
              controller: widget.controller,
              keyboardType: widget.isPhone
                  ? TextInputType.phone
                  : (widget.isEmail
                        ? TextInputType.emailAddress
                        : TextInputType.text),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              decoration: InputDecoration(
                hintText: widget.hint,
                hintStyle: TextStyle(
                  color: Colors.grey[400],
                  fontWeight: FontWeight.normal,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                suffixIcon: Icon(icon, color: iconColor, size: 20),
              ),
            ),
          ),
        ),
      ],
    );
  }

  IconData _getIconForLabel(String label) {
    switch (label.toLowerCase()) {
      case 'name':
        return Icons.person_outline;
      case 'username':
        return Icons.alternate_email;
      case 'email':
        return Icons.email_outlined;
      case 'phone':
        return Icons.phone_outlined;
      default:
        return Icons.edit;
    }
  }
}

class BottomInwardCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, 0);
    path.lineTo(0, size.height - 40);
    path.quadraticBezierTo(
      size.width / 2,
      size.height - 80,
      size.width,
      size.height - 40,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
