import 'package:flutter/material.dart';
import 'package:lingua/Profile_screen/UserProvider%20.dart';
import 'package:lingua/Profile_screen/avatar_provider.dart';
import 'package:lingua/constants/app_colors.dart';
import 'package:provider/provider.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController(
    text: "34356789",
  );
  final TextEditingController _emailController = TextEditingController(
    text: "uigimini@gmail.com",
  );
  final TextEditingController _phoneController = TextEditingController(
    text: "09199779889",
  );
  int _previewAvatarIndex = 0;
  late String _previewName;

  @override
  void initState() {
    super.initState();
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    _previewName = userProvider.name; // مقدار اولیه از Provider
    _nameController.text = _previewName;

    // listener برای به‌روزرسانی _previewName هنگام تایپ
    _nameController.addListener(() {
      setState(() {
        _previewName = _nameController.text;
      });
    });

    final avatarProvider = Provider.of<AvatarProvider>(context, listen: false);
    _previewAvatarIndex = avatarProvider.mainAvatarIndex;
  }

  @override
  void dispose() {
    _nameController
        .dispose(); // پاکسازی کنترلر (listenerها به طور خودکار حذف می‌شوند)
    super.dispose();
  }

  // Responsive helpers (reference: 375 x 667)
  double _w(double width, double designWidth) => (designWidth / 375) * width;
  double _h(double height, double designHeight) =>
      (designHeight / 667) * height;
  double _fs(double width, double designFontSize) =>
      (designFontSize / 375) * width;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final screenWidth = media.size.width;
    final screenHeight = media.size.height;
    final statusBarHeight = media.padding.top;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SingleChildScrollView(
        child: Stack(
          children: [
            // Background header (edge‑to‑edge)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _buildBackgroundHeader(screenWidth, screenHeight),
            ),
            // Main content
            Column(
              children: [
                // Push content below status bar + proportional spacing
                SizedBox(height: _h(screenHeight, 5) + statusBarHeight),
                Row(
                  children: [
                    SizedBox(width: _h(screenHeight, 10)),

                    IconButton(
                      iconSize: 20,
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Color.fromARGB(255, 0, 0, 0),
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    SizedBox(width: _h(screenHeight, 70)),

                    Text(
                      "Edit Profile",
                      style: TextStyle(
                        color: const Color.fromARGB(255, 0, 0, 0),
                        fontSize: _fs(screenWidth, 18),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: _h(screenHeight, 0) + statusBarHeight),

                _buildAvatarCard(screenWidth, screenHeight),
                SizedBox(height: _h(screenHeight, 60)),

                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: _w(screenWidth, 20),
                  ),
                  child: Column(
                    children: [
                      CustomTextField(
                        label: "Name",
                        controller: _nameController,
                        hint: "Your name",
                        screenWidth: screenWidth,
                        screenHeight: screenHeight,
                        editable: true, // optional, true by default
                      ),
                      SizedBox(height: _h(screenHeight, 8)),
                      CustomTextField(
                        label: "Username",
                        controller: _usernameController,
                        hint: "Username",
                        screenWidth: screenWidth,
                        screenHeight: screenHeight,
                        editable: false, // not editable
                      ),
                      SizedBox(height: _h(screenHeight, 8)),
                      CustomTextField(
                        label: "Email",
                        controller: _emailController,
                        hint: "Email address",
                        isEmail: true,
                        screenWidth: screenWidth,
                        screenHeight: screenHeight,
                        editable: false,
                      ),
                      SizedBox(height: _h(screenHeight, 8)),
                      CustomTextField(
                        label: "Phone",
                        controller: _phoneController,
                        hint: "Phone number",
                        isPhone: true,
                        screenWidth: screenWidth,
                        screenHeight: screenHeight,
                        editable: false,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: _h(screenHeight, 25)),
                _buildDeleteButton(screenWidth, screenHeight),
                SizedBox(height: _h(screenHeight, 40)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackgroundHeader(double w, double h) {
    return ClipPath(
      clipper: BottomInwardCurveClipper(),
      child: Container(
        height: _h(h, 355),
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

  Widget _buildAvatarCard(double w, double h) {
    final screenHeight = MediaQuery.of(context).size.height;
    final avatarProvider = Provider.of<AvatarProvider>(context, listen: false);
    final userName = _previewName;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: _w(w, 20)),
      padding: EdgeInsets.symmetric(horizontal: _w(w, 0), vertical: _w(w, 7)),
      decoration: BoxDecoration(
        color: AppColors.neutral0,
        borderRadius: BorderRadius.circular(_w(w, 24)),
      ),
      child: Column(
        children: [
          // --- آواتار اصلی (پیش‌نمایش) و نام ---
          Column(
            children: [
              CircleAvatar(
                radius: _w(w, 35),
                backgroundImage: AssetImage(
                  AvatarProvider.avatars[_previewAvatarIndex],
                ),
              ),
              SizedBox(height: _h(h, 2)),
              Text(
                userName.isEmpty ? "No Name" : userName,
                style: TextStyle(
                  fontSize: _fs(w, 18),
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          SizedBox(height: _h(h, 10)),

          // --- ردیف آواتارها با نشان‌گر متحرک بر اساس پیش‌نمایش ---
          Container(
            width: double.infinity,
            height: (screenHeight * 0.06).clamp(50.0, 80.0),
            padding: EdgeInsets.symmetric(horizontal: _w(w, 15)),
            color: Colors.grey.shade100,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final double totalWidth = constraints.maxWidth;
                final int count = AvatarProvider.avatars.length;
                final double avatarRadius = _w(w, 18);
                final double avatarDiameter = 2 * avatarRadius;
                final double indicatorWidth = _w(w, 10);
                final double indicatorHeight = _h(h, 3);
                final double spacing =
                    (totalWidth - count * avatarDiameter) / (count + 1);

                final double selectedCenter =
                    spacing +
                    _previewAvatarIndex * (avatarDiameter + spacing) +
                    avatarRadius;
                final double selectedLeft = selectedCenter - indicatorWidth / 2;

                return Stack(
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(AvatarProvider.avatars.length, (
                          index,
                        ) {
                          final isSelected = index == _previewAvatarIndex;

                          return InkWell(
                            onTap: () {
                              // فقط پیش‌نمایش را تغییر بده، provider هنوز تغییر نکند
                              setState(() {
                                _previewAvatarIndex = index;
                              });
                            },
                            borderRadius: BorderRadius.circular(
                              avatarRadius + 4,
                            ),
                            splashColor: Colors.orange.withOpacity(0.3),
                            highlightColor: Colors.transparent,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AnimatedScale(
                                  scale: isSelected ? 1.15 : 1.0,
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.elasticOut,
                                  child: CircleAvatar(
                                    radius: avatarRadius,
                                    backgroundColor: const Color.fromARGB(
                                      255,
                                      255,
                                      23,
                                      23,
                                    ),
                                    backgroundImage: AssetImage(
                                      AvatarProvider.avatars[index],
                                    ),
                                  ),
                                ),
                                SizedBox(height: _h(h, 2)),
                              ],
                            ),
                          );
                        }),
                      ),
                    ),
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      left: selectedLeft,
                      top:
                          (constraints.maxHeight / 2) + avatarRadius + _h(h, 2),
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 200),
                        opacity: 1.0,
                        child: Container(
                          width: indicatorWidth,
                          height: indicatorHeight,
                          decoration: BoxDecoration(
                            color: Colors.orange,
                            borderRadius: BorderRadius.circular(_w(w, 4)),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          SizedBox(height: _h(h, 8)),

          // --- دکمه تغییر آواتار (اعمال تغییر نهایی) ---
          InkWell(
            onTap: () {
              avatarProvider.changeAvatar(_previewAvatarIndex);
              // ۲. تغییر نام در UserProvider
              context.read<UserProvider>().updateName(_previewName);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Avatar updated successfully!")),
              );
            },
            child: SizedBox(
              width: _w(w, 165),
              height: _h(h, 29),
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

  Widget _buildDeleteButton(double w, double h) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: _w(w, 24)),
      height: _h(h, 35),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_w(w, 16)),
        boxShadow: [
          BoxShadow(
            color: Colors.red.withOpacity(1),
            blurRadius: 0,
            offset: Offset(0, _h(h, 3)),
            spreadRadius: 0,
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () {
          // پاک کردن تمام فیلدها
          _nameController.clear();
          _usernameController.clear();
          _emailController.clear();
          _phoneController.clear();

          // به‌روزرسانی UserProvider تا نام خالی شود
          Provider.of<UserProvider>(context, listen: false).updateName('');

          // نمایش اسنک‌بار تأیید
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Account deleted')));
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFFEBEE),
          foregroundColor: Colors.red,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_w(w, 16)),
          ),
        ),
        child: Text(
          "DELETE ACCOUNT",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: _fs(w, 13)),
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------
// Responsive CustomTextField
// ----------------------------------------------------------------
class CustomTextField extends StatefulWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final bool isEmail;
  final bool isPhone;
  final double screenWidth;
  final double screenHeight;
  final bool editable; // new parameter

  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    required this.hint,
    this.isEmail = false,
    this.isPhone = false,
    required this.screenWidth,
    required this.screenHeight,
    this.editable = true, // default to true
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
    if (widget.editable) {
      widget.controller.addListener(_checkValidation);
    }
  }

  void _checkValidation() {
    if (mounted) {
      setState(() => isValid = widget.controller.text.isNotEmpty);
    }
  }

  double _w(double designWidth) => (designWidth / 350) * widget.screenWidth;
  double _h(double designHeight) => (designHeight / 990) * widget.screenHeight;
  double _fs(double designFontSize) =>
      (designFontSize / 450) * widget.screenWidth;

  @override
  Widget build(BuildContext context) {
    // Determine shadow color based on editability and validity
    final Color shadowColor;
    final IconData icon;
    final Color iconColor;
    if (widget.editable) {
      // اگر فیلد خالی است => قرمز، اگر پر است => سبز (بدون توجه به فوکوس)
      shadowColor = isValid
          ? const Color(0xFF4CAF50).withOpacity(0.9) // سبز
          : Colors.redAccent.withOpacity(0.9); // قرمز
      icon = isValid ? Icons.check : Icons.close;
      iconColor = isValid ? const Color(0xFF4CAF50) : Colors.redAccent;
    } else {
      // غیرقابل ویرایش: اگر خالی نباشد سبز، وگرنه خاکستری کمرنگ
      shadowColor = isValid
          ? const Color(0xFF4CAF50).withOpacity(0.9)
          : Colors.grey.withOpacity(0.5);
      icon = isValid ? Icons.check : Icons.close;
      iconColor = isValid ? const Color(0xFF4CAF50) : Colors.grey;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              _getIconForLabel(widget.label),
              size: _w(16),
              color: Colors.grey[600],
            ),
            SizedBox(width: _w(8)),
            Text(
              widget.label,
              style: TextStyle(
                color: Colors.grey[600],
                fontWeight: FontWeight.w600,
                fontSize: _fs(14),
              ),
            ),
          ],
        ),
        SizedBox(height: _h(8)),
        // Only wrap with Focus if editable
        widget.editable
            ? Focus(
                onFocusChange: (focus) => setState(() => hasFocus = focus),
                child: _buildTextField(shadowColor, icon, iconColor),
              )
            : _buildTextField(shadowColor, icon, iconColor),
      ],
    );
  }

  Widget _buildTextField(Color shadowColor, IconData icon, Color iconColor) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_w(16)),
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            blurRadius: 0,
            offset: Offset(0, _h(3)),
            spreadRadius: 0,
          ),
        ],
      ),
      child: TextField(
        controller: widget.controller,
        readOnly: !widget.editable, // make non‑editable fields read‑only
        keyboardType: widget.isPhone
            ? TextInputType.phone
            : widget.isEmail
            ? TextInputType.emailAddress
            : TextInputType.text,
        style: TextStyle(
          fontSize: _fs(16),
          fontWeight: FontWeight.bold,
          color: widget.editable ? Colors.black87 : Colors.grey[700],
        ),
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: TextStyle(
            color: Colors.grey[400],
            fontWeight: FontWeight.normal,
            fontSize: _fs(16),
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: _w(20),
            vertical: _h(16),
          ),
          suffixIcon: Icon(icon, color: iconColor, size: _w(15)),
        ),
      ),
    );
  }

  IconData _getIconForLabel(String label) {
    switch (label.toLowerCase()) {
      case 'name':
        return Icons.person_outline;
      case 'username':
        return Icons.person_2_outlined;
      case 'email':
        return Icons.alternate_email;
      case 'phone':
        return Icons.phone_in_talk_outlined;
      default:
        return Icons.edit;
    }
  }
}

// No changes needed in the clipper – it works with the container’s size.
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
