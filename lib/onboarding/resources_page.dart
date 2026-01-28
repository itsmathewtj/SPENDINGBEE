import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:spendingbee_web_user/onboarding/about_page.dart';
import 'package:spendingbee_web_user/onboarding/features_page.dart';
import 'package:spendingbee_web_user/onboarding/login_page.dart';
import 'package:spendingbee_web_user/onboarding/pricing_page.dart';
import 'package:spendingbee_web_user/onboarding/resources_page.dart';

class ResourcesPage extends StatelessWidget {
  const ResourcesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
  top: 0,
  left: 0,
  right: 0,
  height: 600,  
  child: Image.asset(
    'assets/images/bg.jpeg',
    fit: BoxFit.cover,
  ),
),
           Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.35),
            ),
          ),

           Column(
            children: [
              const _TopNav(),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: const [
                      SizedBox(height: 70),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 30),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(child: PricingHeaderSection())
                          ],
                        ),
                      ),

                      const SizedBox(height: 100),

                      ResourcesSection(),

                      PopularGuidesSection(),

                      ContactSupportSection(),

                      FooterSection(),

 
                     

                     ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


class _TopNav extends StatelessWidget {
  const _TopNav();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 30),
      decoration: BoxDecoration(
        color: const Color(0xFF020617),
        border: Border(
          bottom: BorderSide(color: Colors.white.withOpacity(.05)),
        ),
      ),
      child: Row(
        children: [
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

          const Spacer(),
          _NavItem(
  'Features',
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FeaturesPage()),
    );
  },
),
_NavItem(
  'Pricing',
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PricingPage()),
    );
  },
),
_NavItem(
  'Resources',
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ResourcesPage()),
    );
  },
),
_NavItem(
  'About',
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AboutPage()),
    );
  },
),
const SizedBox(width: 250),

          InkWell(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  },
  child: const Padding(
    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    child: Text(
      'Log in',
      style: TextStyle(color: Colors.white70),
    ),
  ),
),
const SizedBox(width: 16),

          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Get Started Free',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _NavItem(
    this.title, {
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}


//PricingHeaderSection
class PricingHeaderSection extends StatelessWidget {
  const PricingHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 110,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                'Resources & Support',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 54,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: -0.5,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Everything you need to master SpendingBee and optimize your ad campaigns.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFFB6BDD7),
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


//Resources Section
class ResourcesSection extends StatelessWidget {
  const ResourcesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF8FAFC),  
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 80),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 3,
        mainAxisSpacing: 32,
        crossAxisSpacing: 32,
        childAspectRatio: 1.45,
        children: const [
          HoverResourceCard(
            icon: Icons.menu_book_outlined,
            title: 'Documentation',
            description:
                'Comprehensive guides to help you get started and master SpendingBee.',
            actionText: 'Read Docs',
          ),
          HoverResourceCard(
            icon: Icons.description_outlined,
            title: 'Blog',
            description:
                'Tips, strategies, and insights from our team of performance marketing experts.',
            actionText: 'Read Blog',
          ),
          HoverResourceCard(
            icon: Icons.videocam_outlined,
            title: 'Video Tutorials',
            description:
                'Step-by-step video guides to help you make the most of every feature.',
            actionText: 'Watch Videos',
          ),
          HoverResourceCard(
            icon: Icons.help_outline,
            title: 'Help Center',
            description:
                'Find answers to common questions and troubleshooting guides.',
            actionText: 'Get Help',
          ),
          HoverResourceCard(
            icon: Icons.forum_outlined,
            title: 'Community',
            description:
                'Join our community of marketers to share strategies and get advice.',
            actionText: 'Join Community',
          ),
          HoverResourceCard(
            icon: Icons.mail_outline,
            title: 'Contact Support',
            description:
                'Need personalized help? Our support team is here for you.',
            actionText: 'Contact Us',
          ),
        ],
      ),
    );
  }
}
class HoverResourceCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final String actionText;

  const HoverResourceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.actionText,
  });

  @override
  State<HoverResourceCard> createState() => _HoverResourceCardState();
}

class _HoverResourceCardState extends State<HoverResourceCard> {
  bool isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => isHovering = true),
      onExit: (_) => setState(() => isHovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        transform:
            Matrix4.translationValues(0, isHovering ? -4 : 0, 0),
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isHovering ? 0.12 : 0.08),
              blurRadius: isHovering ? 40 : 24,
              offset: const Offset(0, 18),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon box
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isHovering
                    ? const Color(0xFFE0E7FF)
                    : const Color(0xFFEEF2FF),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                widget.icon,
                size: 26,
                color: const Color(0xFF6366F1),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0F172A),
              ),
            ),

            const SizedBox(height: 12),

            Text(
              widget.description,
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
                color: Color(0xFF64748B),
              ),
            ),

            const Spacer(),

            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.actionText,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF6366F1),
                  ),
                ),
                const SizedBox(width: 6),
                AnimatedSlide(
                  duration: const Duration(milliseconds: 200),
                  offset:
                      isHovering ? const Offset(0.15, 0) : Offset.zero,
                  child: const Icon(
                    Icons.arrow_forward,
                    size: 18,
                    color: Color(0xFF6366F1),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


//PopularGuides Section
class PopularGuidesSection extends StatelessWidget {
  const PopularGuidesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(  
      color: Colors.white,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 80),
            child: Column(
              children: [
                const Text(
                  'Popular Guides',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
                ),

                const SizedBox(height: 14),

                const Text(
                  'Start with these essential guides to get the most out of SpendingBee.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 17,
                    color: Color(0xFF64748B),
                    height: 1.6,
                  ),
                ),

                const SizedBox(height: 48),

                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 3.1,
                  children: const [
                    GuideCard(
                      title: 'Getting Started with SpendingBee',
                      description:
                          'Learn how to set up your account, connect platforms, and run your first simulation.',
                      readTime: '5 min read',
                    ),
                    GuideCard(
                      title: 'Understanding Simulation Scores',
                      description:
                          'Deep dive into how our AI calculates scores and what each metric means.',
                      readTime: '8 min read',
                    ),
                    GuideCard(
                      title: 'Optimizing Your Campaigns',
                      description:
                          'Best practices for using SpendingBee insights to improve your ad performance.',
                      readTime: '10 min read',
                    ),
                    GuideCard(
                      title: 'Waste Detection Guide',
                      description:
                          'How to identify and fix budget leaks in your advertising campaigns.',
                      readTime: '7 min read',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class GuideCard extends StatelessWidget {
  final String title;
  final String description;
  final String readTime;

  const GuideCard({
    super.key,
    required this.title,
    required this.description,
    required this.readTime,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 239, 239, 239),    
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ),
              Text(
                readTime,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color.fromARGB(255, 56, 105, 173),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: const TextStyle(
              fontSize: 15,
              height: 1.6,
              color: Color(0xFF475569),
            ),
          ),
        ],
      ),
    );
  }
}



//ContactSupport Section 

class ContactSupportSection extends StatefulWidget {
  const ContactSupportSection({super.key});

  @override
  State<ContactSupportSection> createState() => _ContactSupportSectionState();
}

class _ContactSupportSectionState extends State<ContactSupportSection> {
  final _formKey = GlobalKey<FormState>();

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: Color(0xFF94A3B8),
        fontSize: 14,
      ),
      filled: true,
      fillColor: const Color(0xFF1E293B),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide:
            BorderSide(color: Colors.white.withOpacity(0.15)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Color(0xFF6366F1),
          width: 2,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide:
            const BorderSide(color: Colors.red, width: 2),
      ),
      errorStyle: const TextStyle(color: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white, // ✅ PAGE BG
      padding: const EdgeInsets.symmetric(vertical: 100),
      child: Center(
        child: Container(
           constraints: const BoxConstraints(
            maxWidth: 1440,  
          ),
          padding:
              const EdgeInsets.symmetric(horizontal: 160, vertical: 32),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF0B1220),
                Color(0xFF020617),
              ],
            ),
          ),
          child: Column(
            children: [
              const Icon(
                Icons.mail_outline,
                size: 42,
                color: Color(0xFF6366F1),
              ),
              const SizedBox(height: 16),
              const Text(
                'Contact Support',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              const SizedBox(
                width: 600,
                child: Text(
                  'Have a question or need help? Fill out the form below and our team will get back to you within 24 hours.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.6,
                    color: Color(0xFFCBD5E1),
                  ),
                ),
              ),
              const SizedBox(height: 48),

              /// FORM WIDTH (UNCHANGED)
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14),
                              decoration:
                                  _inputDecoration('Your name'),
                              validator: (v) =>
                                  v == null || v.isEmpty
                                      ? 'Name is required'
                                      : null,
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: TextFormField(
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14),
                              decoration:
                                  _inputDecoration('Your email'),
                              validator: (v) =>
                                  v == null || v.isEmpty
                                      ? 'Email is required'
                                      : null,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      TextFormField(
                        style: const TextStyle(
                            color: Colors.white, fontSize: 14),
                        decoration: _inputDecoration('Subject'),
                        validator: (v) =>
                            v == null || v.isEmpty
                                ? 'Subject is required'
                                : null,
                      ),
                      const SizedBox(height: 18),
                      TextFormField(
                        maxLines: 4,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 14),
                        decoration: _inputDecoration(
                            'How can we help you?'),
                        validator: (v) =>
                            v == null || v.length < 10
                                ? 'Message must be at least 10 characters'
                                : null,
                      ),
                      const SizedBox(height: 36),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color(0xFF6366F1),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 30, vertical: 24),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(30),
                            ),
                          ),
                          icon: const Icon(Icons.send,
                              color: Colors.white),
                          label: const Text(
                            'Send Message',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              // submit logic
                            }
                          },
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
    );
  }
}





//Footer Section
class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 40),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.fromARGB(255, 4, 10, 39),
            Color.fromARGB(255, 4, 10, 39),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TOP CONTENT
          Wrap(
            spacing: 130,
            runSpacing: 50,
            children: [
              _FooterBrand(),
              _FooterColumn(
                title: 'Product',
                items: ['Features', 'Pricing', 'Integrations', 'Changelog'],
              ),
              _FooterColumn(
                title: 'Resources',
                items: ['Cocumentation', 'Blog', 'Case Studies', 'Help Center'],
              ),
              _FooterColumn(
                title: 'Company',
                items: ['About', 'Careers', 'Contact', 'Partners'],
              ),
              _FooterColumn(
                title: 'Legal',
                items: ['Privacy Policy', 'Terms of Service', 'Cookie Policy'],
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// DIVIDER
          Divider(color: Colors.white.withOpacity(0.12)),

          const SizedBox(height: 20),

          /// BOTTOM ROW
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                '© 2024 SpendingBee. All rights reserved.',
                style: TextStyle(
                  color: Color(0xFF94A3B8),
                  fontSize: 14,
                ),
              ),
              const Spacer(),
              const _FooterTextLink('Twitter'),
              const SizedBox(width: 24),
              const _FooterTextLink('LinkedIn'),
              const SizedBox(width: 24),
              const _FooterTextLink('YouTube'),
            ],
          ),
        ],
      ),
    );
  }
}
class _FooterBrand extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         Row(
              children: [
                // Image.asset(
                //   'assets/images/Logos.png',
                //   height: 36,
                //   fit: BoxFit.contain,
                // ),
                const SizedBox(width: 4),
                const Text(
                  'Spending',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
                const Text(
                  'Bee',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
              ],
            ),

          const SizedBox(height: 18),
          const Text( 
            'Test, fix, and scale your ads with AI-powered simulations.',
            style: TextStyle(
              color: Color(0xFF94A3B8),
              fontSize: 15,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 24),

          /// SOCIAL ICONS
          // Row(
          //   children: const [
          //     _SocialIcon(Icons.alternate_email),
          //     _SocialIcon(Icons.business),
          //     _SocialIcon(Icons.play_circle_outline),
          //     _SocialIcon(Icons.camera_alt_outlined),
          //   ],
          // ),
        ],
      ),
    );
  }
}
class _FooterColumn extends StatelessWidget {
  final String title;
  final List<String> items;

  const _FooterColumn({
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 16),
        ...items.map(
          (e) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              e,
              style: const TextStyle(
                color: Color(0xFF94A3B8),
                fontSize: 15,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FooterStatus extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;

  const _FooterStatus(this.icon, this.text, this.color);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            color: Color(0xFF94A3B8),
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
class _FooterTextLink extends StatelessWidget {
  final String text;

  const _FooterTextLink(this.text);

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
