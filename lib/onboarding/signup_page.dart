import 'package:flutter/material.dart';
import 'package:spendingbee_web_user/onboarding/login_page.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  bool _obscurePassword = true;

  InputDecoration _fieldDecoration({
    required String hint,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: Color(0xFF9CA3AF),
        fontSize: 14,
      ),
      prefixIcon: Icon(icon, color: Color(0xFF9CA3AF), size: 18),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: const Color(0xFF4B5563),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.08)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide:
            const BorderSide(color: Color(0xFF6366F1), width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 80),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 36),
                decoration: BoxDecoration(
                  color: const Color(0xFF374151),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// Logo + Brand
                    Row(
  children: [
    /// BACK BUTTON
    IconButton(
      icon: const Icon(
        Icons.arrow_back_ios_new,
        size: 18,
        color: Color(0xFFD1D5DB),
      ),
      onPressed: () {
        Navigator.pop(context);
      },
    ),

    const SizedBox(width: 60,),


    /// LOGO + TEXT
    Row(
      children: const [
        Image(
          image: AssetImage('assets/images/Logoo.png'),
          width: 54,
          height: 54,
          fit: BoxFit.contain,
        ),
        SizedBox(width: 6),
        Text(
          'SpendingBee',
          style: TextStyle(
            color: Color.fromARGB(255, 218, 147, 4),
            fontWeight: FontWeight.w700,
            fontSize: 26,
          ),
        ),
      ],
    ),

    const Spacer(), // keeps logo centered
  ],
),


                    const SizedBox(height: 28),

                    /// Heading
                    const Text(
                      'Start your 7-day free trial',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'No credit card required',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFFD1D5DB),
                      ),
                    ),

                    const SizedBox(height: 28),

                    /// Full Name
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Full Name',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFFD1D5DB),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                      decoration: _fieldDecoration(
                        hint: 'John Doe',
                        icon: Icons.person_outline,
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// Email
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Email',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFFD1D5DB),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                      decoration: _fieldDecoration(
                        hint: 'you@example.com',
                        icon: Icons.mail_outline,
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// Password
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Password',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFFD1D5DB),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      obscureText: _obscurePassword,
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                      decoration: _fieldDecoration(
                        hint: '••••••••',
                        icon: Icons.lock_outline,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: const Color(0xFF9CA3AF),
                            size: 18,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    /// Role selector
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'I am a...',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFFD1D5DB),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 44,
                            decoration: BoxDecoration(
                              color: const Color(0xFF4338CA)
                                  .withOpacity(0.15),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: const Color(0xFF6366F1),
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const Text(
                              'Advertiser',
                              style: TextStyle(
                                color: Color(0xFF6366F1),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Container(
                            height: 44,
                            decoration: BoxDecoration(
                              color: const Color(0xFF4B5563),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.1),
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const Text(
                              'Agency',
                              style: TextStyle(
                                color: Color(0xFFD1D5DB),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    /// Checkbox
                    Row(
                      children: const [
                        Icon(Icons.check_box_outline_blank,
                            size: 18, color: Color(0xFF9CA3AF)),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'I prefer one-time pay-per-use',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFFD1D5DB),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    /// CTA
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6366F1),
                          padding:
                              const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {},
                        child: const Text(
                          'Start Free Trial',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    /// Divider
                    Row(
                      children: const [
                        Expanded(child: Divider(color: Color(0xFF6B7280))),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            'or',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF9CA3AF),
                            ),
                          ),
                        ),
                        Expanded(child: Divider(color: Color(0xFF6B7280))),
                      ],
                    ),

                    const SizedBox(height: 20),

                    /// Google
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          padding:
                              const EdgeInsets.symmetric(vertical: 14),
                          side: BorderSide(
                              color: Colors.white.withOpacity(0.2)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        icon: const Text(
                          'G',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        label: const Text(
                          'Continue with Google',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        onPressed: () {},
                      ),
                    ),

                    const SizedBox(height: 26),

                    /// Footer
                    Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    const Text(
      'Already have an account?',
      style: TextStyle(
        fontSize: 13,
        color: Color(0xFFD1D5DB),
      ),
    ),
    const SizedBox(width: 6),

    /// LOGIN NAVIGATION
    GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const LoginPage(),
          ),
        );
      },
      child: const Text(
        'Log in',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Color(0xFF6366F1),
        ),
      ),
    ),
  ],
),

                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
