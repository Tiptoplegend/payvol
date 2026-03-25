import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> 
with SingleTickerProviderStateMixin {
  
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );

    _scaleAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutCubic),
      ),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.1, 0.6, curve: Curves.easeOut),
      ),
    );

    _slideAnimation = Tween<double>(begin: 20.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.3, 0.8, curve: Curves.easeOutCubic),
      ),
    );

    _controller.addStatusListener((AnimationStatus status) {
      if (status == AnimationStatus.completed && mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute<void>(
            builder: (_) => const LoginPage(),
          ),
        );
      }
    });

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
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SizedBox(height: 5),
                Center(
                  child: Image.asset(
                    "assets/payvol_logo_transparent.png",
                    width: 170,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height:20),
                const Center(
                  child: Text(
                    "Login to your account",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                _fieldLabel("Email"),
                const SizedBox(height: 8),
                _email(),
                const SizedBox(height: 18),
                _fieldLabel("Password"),
                const SizedBox(height: 8),
                _password(),
                const SizedBox(height: 16),
                Row(
                  children: const <Widget>[
                    _RememberMe(),
                    Spacer(),
                    Text(
                      "Forgot Password?",
                      style: TextStyle(
                        color: Color(0xFFD6DAE0),
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                _loginButton(),
                const SizedBox(height: 24),
                const _DividerWithText(),
                const SizedBox(height: 20),
                _socialButton(
                  assetIconPath: "assets/google.png",
                  label: "Continue with Google",
                ),

                const SizedBox(height: 14),
                _socialButton(
                  assetIconPath: "assets/apple.png",
                  label: "Continue with Apple",
                ),

                const SizedBox(height: 34),
                Center(
                  child: RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        color: Color(0xFFB0B6BF),
                        fontSize: 15,
                      ),
                      children: <InlineSpan>[
                        TextSpan(text: "Don’t have an account? "),
                        TextSpan(
                          text: "Create an account",
                          style: TextStyle(
                            color: Color.fromARGB(255, 134, 134, 255),
                          ),
                        ),
                      ],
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

  Widget _password() {
    return _roundedInput(
      hint: "Enter password",
      icon: Icons.lock_outline,
      obscureText: true,
    );
  }

  Widget _loginButton() {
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
          textStyle: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        child: const Text("Login"),
      ),
    );
  }

  Widget _roundedInput({
    required String hint,
    required IconData icon,
    required bool obscureText,
  }) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.24),
        borderRadius: BorderRadius.circular(33),
        border: Border.all(
          color: const Color.fromARGB(255, 184, 184, 253),
          width: 1.0,
        ),
      ),
      child: TextField(
        obscureText: obscureText,
        style: const TextStyle(color: Colors.white, fontSize: 18),
        decoration: InputDecoration(
          border: InputBorder.none,
          prefixIcon: Icon(icon, color: Color(0xFFE5E8ED), size: 26),
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(0xFF9DA3AD),
            fontSize: 17,
          ),
        ),
      ),
    );
  }

 
  Widget _socialButton({
    IconData? icon,
    String? assetIconPath,
    required String label,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 60, // slightly bigger
      child: OutlinedButton.icon(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          side: const BorderSide(color: Color.fromARGB(255, 176, 176, 255), width: 1.0),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
        ),
        icon: assetIconPath != null ? SizedBox(width: 36, height: 36, child: Image.asset(assetIconPath)) : Icon(icon ?? Icons.circle, size: 28),
        label: Text(label, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),
      ),
    );
  }
}

class _RememberMe extends StatelessWidget {
  const _RememberMe();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white70, width: 2),
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          "Remember me",
          style: TextStyle(
            color: Color(0xFFD6DAE0),
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}

class _DividerWithText extends StatelessWidget {
  const _DividerWithText();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const <Widget>[
        Expanded(child: Divider(color:const Color.fromARGB(255, 139, 139, 255), thickness: 1)),
        SizedBox(width: 12),
        Text(
          "Or continue with",
          style: TextStyle(
            color: Color(0xFFADB3BB),
            fontSize: 16,
          ),
        ),
        SizedBox(width: 12),
        Expanded(child: Divider(color: const Color.fromARGB(255, 139, 139, 255), thickness: 1)),
      ],
    );
  }
}