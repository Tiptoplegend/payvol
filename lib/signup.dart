// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'signin.dart'; 

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup>
    with SingleTickerProviderStateMixin {
  bool _agreeTerms = false;

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<Offset> _leftSlideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _leftSlideAnimation = Tween<Offset>(
      begin: const Offset(-0.2, 0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[
              Color(0xFF1B1D24),
              Color(0xFF101216),
              Color(0xFF050607),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SizedBox(height: 8),

                Center(
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: Image.asset(
                        "assets/payvol_logo_transparent.png",
                        width: 160,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                SlideTransition(
                  position: _leftSlideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: const Center(
                      child: Text(
                        "Create Account",
                        style: TextStyle(
                          fontFamily: "Poppins",
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                SlideTransition(
                  position: _leftSlideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _fieldLabel("Email"),
                        const SizedBox(height: 8),
                        _email(),
                        const SizedBox(height: 18),
                        _fieldLabel("Password"),
                        const SizedBox(height: 8),
                        _password(),
                        const SizedBox(height: 16),
                        _fieldLabel("Confirm Password"),
                        const SizedBox(height: 8),
                        _confirmPassword(),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                SlideTransition(
                  position: _leftSlideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Row(
                      children: [
                        _AgreeTerms(),
                        const Spacer(),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                SlideTransition(
                  position: _leftSlideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: _signupButton(),
                  ),
                ),

                const SizedBox(height: 24),

                SlideTransition(
                  position: _leftSlideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: _dividerWithText(),
                  ),
                ),

                const SizedBox(height: 16),

                SlideTransition(
                  position: _leftSlideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Row(
                      children: [
                        Expanded(
                          child: _socialButton(
                            assetIconPath: "assets/google.png",
                            label: "Continue with Google",
                            textStyle: const TextStyle(
                              fontSize: 15,
                              fontFamily: "Poppins",
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _socialButton(
                            assetIconPath: "assets/apple.png",
                            label: "Continue with Apple",
                            textStyle: const TextStyle(
                              fontSize: 15,
                              fontFamily: "Poppins",
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                SlideTransition(
                  position: _leftSlideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Center(
                      child: RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            color: Color(0xFFB0B6BF),
                            fontSize: 15,
                          ),
                          children: <InlineSpan>[
                            const TextSpan(text: "Already have an account? "),
                            TextSpan(
                              text: "Login",
                              style: const TextStyle(
                                color: Color.fromARGB(255, 134, 134, 255),
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.pop(context);
                                },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _fieldLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: Color(0xFFD6DAE0),
        fontFamily: "Poppins",
        fontSize: 18,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _email() {
    return _roundedInput(
      hint: "Enter email",
      icon: Icons.email_outlined,
      obscureText: false,
    );
  }

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  Widget _password() {
    return _roundedInput(
      hint: "Enter password",
      icon: Icons.lock_outline,
      obscureText: _obscurePassword,
      suffixIcon: IconButton(
        icon: Icon(
          _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          color: const Color(0xFFE5E8ED).withOpacity(0.6),
          size: 24,
        ),
        onPressed: () {
          setState(() {
            _obscurePassword = !_obscurePassword;
          });
        },
      ),
    );
  }

  Widget _confirmPassword() {
    return _roundedInput(
      hint: "Confirm password",
      icon: Icons.lock_outline,
      obscureText: _obscureConfirmPassword,
      suffixIcon: IconButton(
        icon: Icon(
          _obscureConfirmPassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          color: const Color(0xFFE5E8ED).withOpacity(0.6),
          size: 24,
        ),
        onPressed: () {
          setState(() {
            _obscureConfirmPassword = !_obscureConfirmPassword;
          });
        },
      ),
    );
  }

  Widget _signupButton() {
    return SizedBox(
      width: double.infinity,
      height: 53,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF3E3EFE),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
        ),
        child: const Text(
          "Create Account",
          style: TextStyle(
            fontFamily: "Poppins",
            fontSize: 17,
            
          ),
        ),
      ),
    );
  }

  Widget _dividerWithText() {
    return const Row(
      children: <Widget>[
        Expanded(
          child: Divider(
            color: Color.fromARGB(255, 139, 139, 255),
            thickness: 0.5,
            height: 2,
          ),
        ),
        SizedBox(width: 16),
        Text(
          "Or continue with",
          style: TextStyle(
            color: Color(0xFFADB3BB),
            fontSize: 15,
            fontFamily: "Poppins",
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(width: 16),
        Expanded(
          child: Divider(
            color: Color.fromARGB(255, 139, 139, 255),
            thickness: 0.5,
            height: 2,
          ),
        ),
      ],
    );
  }

  Widget _socialButton({
    IconData? icon,
    String? assetIconPath,
    required String label, required TextStyle textStyle,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: OutlinedButton.icon(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          side: const BorderSide(
            color: Color.fromARGB(255, 176, 176, 255),
            width: 0.3,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
        ),
        icon: assetIconPath != null
            ? SizedBox(
                width: 36,
                height: 36,
                child: Image.asset(assetIconPath),
              )
            : Icon(icon ?? Icons.circle),
        label: Text(label),
      ),
    );
  }

  Widget _roundedInput({
    required String hint,
    required IconData icon,
    required bool obscureText,
    Widget? suffixIcon,
  }) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.24),
        borderRadius: BorderRadius.circular(33),
        border: Border.all(
          color: const Color.fromARGB(255, 184, 184, 253),
          width: 0.5,
        ),
      ),
      child: TextField(
        obscureText: obscureText,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          border: InputBorder.none,
          prefixIcon: Icon(icon, color: Color(0xFFE5E8ED)),
          suffixIcon: suffixIcon,
          hintText: hint,
          hintStyle: const TextStyle(color: Color(0xFF9DA3AD)),
        ),
      ),
    );
  }

  Widget _AgreeTerms() {
    return GestureDetector(
      onTap: () {
        setState(() {
          _agreeTerms = !_agreeTerms;
        });
      },
      child: Row(
        children: <Widget>[
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: _agreeTerms ? const Color(0xFF3E3EFE) : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: Colors.white.withOpacity(0.7),
                width: 0.8,
              ),
            ),
            child: _agreeTerms 
              ? const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 16,
                )
              : null,
          ),
          const SizedBox(width: 8),
          RichText(
            text: TextSpan(
              style: const TextStyle(
                color: Color(0xFFD6DAE0),
                fontSize: 14,
              ),
              children: const <TextSpan>[
                TextSpan(text: " Agree to ",
                style: TextStyle(
                    fontFamily: "Poppins",
                    fontWeight:FontWeight.w300, 
                    color: Color(0xFFD6DAE0),
                  ) 
                ),
                TextSpan(
                  text: "Terms & Privacy",
                  style: TextStyle(
                    fontFamily: "Poppins",
                    fontWeight: FontWeight.w300,
                    color: Color.fromARGB(255, 134, 134, 255),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

