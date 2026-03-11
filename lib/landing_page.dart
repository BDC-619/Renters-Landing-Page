import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:renters_landing_page_tsr/landing_page_footer.dart';
import 'package:renters_landing_page_tsr/services/waitlist_service.dart';

/// Tradie Space Rent - Renter-focused landing page
class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final GlobalKey _registerKey = GlobalKey();
  final GlobalKey _howItWorksKey = GlobalKey();
  final GlobalKey _findSpaceKey = GlobalKey();
  final ScrollController _scrollController = ScrollController();

  void _scrollToRegister() {
    final context = _registerKey.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  void _scrollToHowItWorks() {
    final context = _howItWorksKey.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  void _scrollToFindSpace() {
    final context = _findSpaceKey.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AnnouncementBar(),
            StickyNavbar(onJoinWaitlist: _scrollToRegister),
            HeroSection(onFindSpace: _scrollToFindSpace, onHowItWorks: _scrollToHowItWorks),
            const DarkFeatureStrip(),
            const WhyRentSection(),
            FindSpaceSection(key: _findSpaceKey),
            HowItWorksSection(key: _howItWorksKey),
            LaunchOfferBanner(onClaimSpot: _scrollToRegister),
            RegisterInterestSection(key: _registerKey),
            const AppFooter(),
          ],
        ),
      ),
    ),
  );
}

// [1] TOP ANNOUNCEMENT BAR
class AnnouncementBar extends StatelessWidget {
  const AnnouncementBar({super.key});

  @override
  Widget build(BuildContext context) => Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [Color(0xFF0F172A), Color(0xFF1E293B), Color(0xFF0F172A)],
      ),
    ),
    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
    child: Center(
      child: RichText(
        text: TextSpan(
          style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withValues(alpha: 0.8), fontWeight: FontWeight.w500, letterSpacing: 0.3),
          children: const [
            TextSpan(text: 'Coming soon — '),
            TextSpan(text: 'workshop space and storage space', style: TextStyle(color: Color(0xFFF97316), fontWeight: FontWeight.bold)),
            TextSpan(text: ' built for Aussie tradies.'),
          ],
        ),
      ),
    ),
  );
}

// [2] NAVBAR (sticky)
class StickyNavbar extends StatelessWidget {
  final VoidCallback onJoinWaitlist;
  const StickyNavbar({super.key, required this.onJoinWaitlist});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width <= 768;
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
      width: double.infinity,
      height: isMobile ? 60 : 68,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: 0.92),
            Colors.white.withValues(alpha: 0.82),
          ],
        ),
        border: Border(
          bottom: BorderSide(
            color: const Color(0xFFF97316).withValues(alpha: 0.25),
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 24),
      child: Row(
        children: [
          Flexible(
            child: SvgPicture.asset(
              'assets/images/tsr-logo-full.svg',
              height: isMobile ? 35 : 50,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onJoinWaitlist,
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFFFFAA55), Color(0xFFF97316)],
                ),
                borderRadius: BorderRadius.circular(8),
                boxShadow: [BoxShadow(color: const Color(0xFFF97316).withValues(alpha: 0.4), blurRadius: 12, offset: const Offset(0, 4))],
              ),
              padding: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 24, vertical: isMobile ? 10 : 14),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(isMobile ? 'Join' : 'Join Waitlist', style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: isMobile ? 14 : 16, color: Colors.white, letterSpacing: 0.2)),
                  if (!isMobile) ...[const SizedBox(width: 6), const Text('→', style: TextStyle(color: Colors.white))],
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

// SHARED GLOSSY BUTTON WIDGETS
class _GlossyButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String label;
  final bool arrow;
  const _GlossyButton({required this.onPressed, required this.label, this.arrow = false});

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFFFAA55), Color(0xFFF97316)],
            ),
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFF97316).withValues(alpha: 0.45),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(label, style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 16, color: Colors.white)),
                    if (arrow) ...[const SizedBox(width: 8), const Text('→', style: TextStyle(color: Colors.white, fontSize: 16))],
                  ],
                ),
              ),
              Positioned(
                top: 0, left: 0, right: 0,
                height: 18,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.white.withValues(alpha: 0.18), Colors.transparent],
                    ),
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

class _GlassOutlineButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String label;
  const _GlassOutlineButton({required this.onPressed, required this.label});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.white.withValues(alpha: 0.7), width: 1.5),
        ),
        child: Text(label, style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 16, color: Colors.white)),
      ),
    );
  }
}

// [3] HERO SECTION
class HeroSection extends StatelessWidget {
  final VoidCallback onFindSpace;
  final VoidCallback onHowItWorks;
  const HeroSection({super.key, required this.onFindSpace, required this.onHowItWorks});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width <= 768;
    return SizedBox(
      height: 600,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1504307651254-35680f356dfd?w=1600',
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [const Color(0xFF1E293B).withValues(alpha: 0.88), const Color(0xFF1E293B).withValues(alpha: 0.45)],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 40,
              vertical: isMobile ? 36 : 80,
            ),
            child: Container(
              width: double.infinity,
              constraints: BoxConstraints(maxWidth: isMobile ? double.infinity : 1200),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF97316).withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Text('For Renters', style: GoogleFonts.inter(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Find a Workshop or Storage Space Near You',
                    style: GoogleFonts.inter(
                      fontSize: isMobile ? 28 : 51.2,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      height: 1.1,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(maxWidth: double.infinity),
                    child: Text(
                      'Rent the space you need, when you need it, by the day, week, month or year. Workshops, mechanic bays, warehouses, storage space, yards and more. Tradie Space Rent is a premium booking platform for tradies and small businesses.',
                      style: GoogleFonts.inter(
                        fontSize: isMobile ? 14 : 16.8,
                        color: Colors.white.withValues(alpha: 0.92),
                        height: 1.75,
                      ),
                      softWrap: true,
                      overflow: TextOverflow.visible,
                    ),
                  ),
                  const SizedBox(height: 32),
                  isMobile
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _GlossyButton(onPressed: onFindSpace, label: 'Find a Space', arrow: true),
                          const SizedBox(height: 12),
                          _GlassOutlineButton(onPressed: onHowItWorks, label: 'How It Works'),
                        ],
                      )
                    : Row(
                        children: [
                          _GlossyButton(onPressed: onFindSpace, label: 'Find a Space', arrow: true),
                          const SizedBox(width: 16),
                          _GlassOutlineButton(onPressed: onHowItWorks, label: 'How It Works'),
                        ],
                      ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// [4] DARK FEATURE STRIP
class DarkFeatureStrip extends StatelessWidget {
  const DarkFeatureStrip({super.key});

  @override
  Widget build(BuildContext context) {
    final features = ['No agents', 'Daily, weekly, monthly or yearly hire', 'Verified tradie spaces', 'Nationwide'];
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F172A), Color(0xFF1E293B), Color(0xFF0F172A)],
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Center(
        child: Wrap(
          spacing: 32,
          runSpacing: 16,
          alignment: WrapAlignment.center,
          children: features.map((f) => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle, color: Color(0xFFF97316), size: 20),
              const SizedBox(width: 10),
              Text(f, style: GoogleFonts.inter(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
            ],
          )).toList(),
        ),
      ),
    );
  }
}

// [5] WHY RENT WITH US SECTION
class WhyRentSection extends StatelessWidget {
  const WhyRentSection({super.key});

  @override
  Widget build(BuildContext context) => Container(
    color: Colors.white,
    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 88),
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 860),
        child: Column(
          children: [
            Text('WHY TRADIE SPACE RENT', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFFF97316), letterSpacing: 1.2)),
            const SizedBox(height: 12),
            Text('Why rent with us?', style: GoogleFonts.inter(fontSize: 36, fontWeight: FontWeight.w700, color: const Color(0xFF1E293B), letterSpacing: -0.5, height: 1.7)),
            const SizedBox(height: 48),
            const BenefitRow(number: '1', title: 'Find space close to your job', desc: 'Search by suburb and see verified workshops and storage spaces near where you\'re working.'),
            const SizedBox(height: 20),
            const BenefitRow(number: '2', title: 'Flexible hire — day, week, month or year', desc: 'Flexible hire, daily, weekly, monthly or yearly. Only pay for what you need, with no lock-in contracts for short-term rentals.'),
            const SizedBox(height: 20),
            const BenefitRow(number: '3', title: 'Spaces built for real trade work', desc: 'Workshops, mechanic bays, joineries and warehouses — not office coworking.'),
            const SizedBox(height: 20),
            const BenefitRow(number: '4', title: 'Save on overheads, take on bigger jobs', desc: 'Access space and equipment for a project, then move on.'),
          ],
        ),
      ),
    ),
  );
}

class BenefitRow extends StatefulWidget {
  final String number, title, desc;
  const BenefitRow({super.key, required this.number, required this.title, required this.desc});

  @override
  State<BenefitRow> createState() => _BenefitRowState();
}

class _BenefitRowState extends State<BenefitRow> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) => MouseRegion(
    onEnter: (_) => setState(() => _hover = true),
    onExit: (_) => setState(() => _hover = false),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      transform: _hover ? Matrix4.translationValues(0, -4, 0) : Matrix4.identity(),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: _hover
            ? const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFF97316), Color(0xFFFFAA55)],
              )
            : const LinearGradient(
                colors: [Color(0xFFE2E8F0), Color(0xFFF1F5F9)],
              ),
        boxShadow: _hover
            ? [BoxShadow(color: const Color(0xFFF97316).withValues(alpha: 0.18), blurRadius: 28, offset: const Offset(0, 8))]
            : [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 12, offset: const Offset(0, 2))],
      ),
      padding: const EdgeInsets.all(1.5),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
        child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFFFAA55), Color(0xFFF97316)],
              ),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFF97316).withValues(alpha: 0.35),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Text(widget.number, style: GoogleFonts.inter(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.title, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF1E293B), letterSpacing: -0.2)),
                const SizedBox(height: 6),
                Text(widget.desc, style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF64748B), height: 1.65)),
              ],
            ),
          ),
        ],
      ),
    ),
      ),
  );
}

// [6] FIND THE RIGHT SPACE SECTION
class FindSpaceSection extends StatelessWidget {
  const FindSpaceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth <= 768;
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF8FAFC), Color(0xFFFFF7ED), Color(0xFFF8FAFC)],
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 40,
        vertical: isMobile ? 68 : 88,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            children: [
              Text('WHAT\'S AVAILABLE', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFFF97316), letterSpacing: 1.2)),
              const SizedBox(height: 12),
              Text(
                'Find the right space for your trade',
                style: GoogleFonts.inter(
                  fontSize: isMobile ? 28 : 36,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1E293B),
                  letterSpacing: -0.5,
                  height: 1.7,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              GridView.count(
                crossAxisCount: isMobile ? 2 : 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: isMobile ? 10 : 16,
                mainAxisSpacing: isMobile ? 10 : 16,
                childAspectRatio: isMobile ? 0.95 : 1.3,
                children: const [
                  SpaceTile(emoji: '🔧', name: 'Workshops', desc: 'Fully equipped trade workshops'),
                  SpaceTile(emoji: '🚗', name: 'Mechanic Bays', desc: 'Hoists and tools included'),
                  SpaceTile(emoji: '🏗️', name: 'Warehouse Bays', desc: 'Large format industrial space'),
                  SpaceTile(emoji: '📦', name: 'Storage Yards', desc: 'Secure outdoor yards'),
                  SpaceTile(emoji: '🏢', name: 'Studio Spaces', desc: 'Clean rooms for detailed work'),
                  SpaceTile(emoji: '⚙️', name: 'Equipment Included', desc: 'Access tools without buying'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SpaceTile extends StatefulWidget {
  final String emoji, name, desc;
  const SpaceTile({super.key, required this.emoji, required this.name, required this.desc});

  @override
  State<SpaceTile> createState() => _SpaceTileState();
}

class _SpaceTileState extends State<SpaceTile> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width <= 768;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: _hover ? Matrix4.translationValues(0, -4, 0) : Matrix4.identity(),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: _hover
              ? const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFF97316), Color(0xFFFFAA55)],
                )
              : const LinearGradient(colors: [Color(0xFFE2E8F0), Color(0xFFF1F5F9)]),
          boxShadow: _hover
              ? [BoxShadow(color: const Color(0xFFF97316).withValues(alpha: 0.2), blurRadius: 24, offset: const Offset(0, 8))]
              : [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 2))],
        ),
        padding: const EdgeInsets.all(1.5),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(13),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 12 : 16,
            vertical: isMobile ? 18 : 24,
          ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.emoji,
              style: const TextStyle(fontSize: 35.2),
            ),
            const SizedBox(height: 12),
            Text(
              widget.name,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1E293B),
                letterSpacing: -0.2,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Flexible(
              child: Text(
                widget.desc,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 12.5,
                  color: const Color(0xFF64748B),
                  height: 1.6,
                ),
                softWrap: true,
                overflow: TextOverflow.visible,
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }
}

// [7] HOW IT WORKS SECTION
class HowItWorksSection extends StatelessWidget {
  const HowItWorksSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width <= 768;
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 40,
        vertical: isMobile ? 68 : 88,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            children: [
              Text('SIMPLE PROCESS', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFFF97316), letterSpacing: 1.2)),
              const SizedBox(height: 12),
              Text(
                'How it works (Renters)',
                style: GoogleFonts.inter(
                  fontSize: isMobile ? 28 : 36,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1E293B),
                  letterSpacing: -0.5,
                  height: 1.7,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              if (isMobile) ..._buildMobileSteps() else _buildDesktopSteps(),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildMobileSteps() => [
    _buildMobileStepCard(
      '1',
      'Search & filter',
      'Enter suburb, pick space type and dates.',
      'https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=800&q=75&fm=jpg&fit=crop&crop=center',
    ),
    const SizedBox(height: 16),
    _buildMobileStepCard(
      '2',
      'Book & pay securely',
      'Pay in-app. No deposits, no hidden fees.',
      'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800&q=75&fm=jpg&fit=crop&crop=center',
    ),
    const SizedBox(height: 16),
    _buildMobileStepCard(
      '3',
      'Show up & get to work',
      'Get access details, arrive, start the job.',
      'https://images.unsplash.com/photo-1504307651254-35680f356dfd?w=800&q=75&fm=jpg&fit=crop&crop=center',
    ),
  ];

  Widget _buildMobileStepCard(String number, String title, String desc, String imageUrl) => Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.09),
          blurRadius: 20,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    clipBehavior: Clip.hardEdge,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.network(
          imageUrl,
          width: double.infinity,
          height: 190,
          fit: BoxFit.cover,
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 20, 18, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFFF97316),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFF97316).withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  number,
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                desc,
                style: GoogleFonts.inter(
                  fontSize: 13.5,
                  color: const Color(0xFF64748B),
                  height: 1.65,
                ),
                softWrap: true,
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _buildDesktopSteps() => Container(
    decoration: BoxDecoration(
      border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 24,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    clipBehavior: Clip.hardEdge,
    child: IntrinsicHeight(
      child: Row(
        children: [
          const Expanded(child: StepColumn(number: '1', title: 'Search & filter', desc: 'Enter suburb, pick space type and dates.')),
          Container(width: 1, color: const Color(0xFFE2E8F0)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(color: const Color(0xFFF97316), borderRadius: BorderRadius.circular(14)),
              alignment: Alignment.center,
              child: const Text('→', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
          Container(width: 1, color: const Color(0xFFE2E8F0)),
          const Expanded(child: StepColumn(number: '2', title: 'Book & pay securely', desc: 'Pay in-app. No deposits, no hidden fees.')),
          Container(width: 1, color: const Color(0xFFE2E8F0)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(color: const Color(0xFFF97316), borderRadius: BorderRadius.circular(14)),
              alignment: Alignment.center,
              child: const Text('→', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
          Container(width: 1, color: const Color(0xFFE2E8F0)),
          const Expanded(child: StepColumn(number: '3', title: 'Show up & get to work', desc: 'Get access details, arrive, start the job.')),
        ],
      ),
    ),
  );
}

class StepColumn extends StatelessWidget {
  final String number, title, desc;
  const StepColumn({super.key, required this.number, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: const BoxDecoration(color: Color(0xFFF97316), shape: BoxShape.circle),
          alignment: Alignment.center,
          child: Text(number, style: GoogleFonts.inter(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
        ),
        const SizedBox(height: 16),
        Text(title, textAlign: TextAlign.center, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF1E293B))),
        const SizedBox(height: 8),
        Text(desc, textAlign: TextAlign.center, style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF64748B), height: 1.4)),
      ],
    ),
  );
}

// [8] LAUNCH OFFER BANNER
class LaunchOfferBanner extends StatelessWidget {
  final VoidCallback onClaimSpot;
  const LaunchOfferBanner({super.key, required this.onClaimSpot});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width <= 768;
    return Container(
      width: double.infinity,
      color: const Color(0xFFFFF7ED),
      padding: EdgeInsets.symmetric(
        horizontal: 20,
        vertical: isMobile ? 40 : 60,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF1E293B).withValues(alpha: 0.25),
                  blurRadius: 40,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 48,
              vertical: isMobile ? 28 : 40,
            ),
            child: isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF97316),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFF97316).withValues(alpha: 0.3),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Text(
                        '🔥 LAUNCH OFFER',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Register now for early access to tradie-friendly spaces.',
                      style: GoogleFonts.inter(
                        fontSize: 16.8,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        height: 1.45,
                        letterSpacing: -0.5,
                      ),
                      textAlign: TextAlign.center,
                      softWrap: true,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Lock in your spot before spaces fill up.',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: Colors.white.withValues(alpha: 0.65),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: onClaimSpot,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF97316),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          elevation: 6,
                          shadowColor: const Color(0xFFF97316).withValues(alpha: 0.4),
                        ),
                        child: Text(
                          'Claim Your Spot →',
                          style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 15, letterSpacing: 0.3),
                        ),
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF97316),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFF97316).withValues(alpha: 0.3),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Text('🔥 LAUNCH OFFER', style: GoogleFonts.inter(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.5)),
                          ),
                          const SizedBox(height: 16),
                          Text('Register now for early access to tradie-friendly spaces.', style: GoogleFonts.inter(fontSize: 25.6, fontWeight: FontWeight.w800, color: Colors.white, height: 1.3, letterSpacing: -0.5)),
                          const SizedBox(height: 8),
                          Text('Lock in your spot before spaces fill up.', style: GoogleFonts.inter(fontSize: 15, color: const Color(0xFF64748B))),
                        ],
                      ),
                    ),
                    const SizedBox(width: 32),
                    ElevatedButton(
                      onPressed: onClaimSpot,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF97316),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        elevation: 6,
                        shadowColor: const Color(0xFFF97316).withValues(alpha: 0.4),
                      ),
                      child: Row(children: [Text('Claim Your Spot', style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 15, letterSpacing: 0.3)), const SizedBox(width: 8), const Text('→')]),
                    ),
                  ],
                ),
          ),
        ),
      ),
    );
  }
}

// [9] REGISTER YOUR INTEREST FORM
class RegisterInterestSection extends StatefulWidget {
  const RegisterInterestSection({super.key});

  @override
  State<RegisterInterestSection> createState() => _RegisterInterestSectionState();
}

class _RegisterInterestSectionState extends State<RegisterInterestSection> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _suburbController = TextEditingController();
  final _phoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  
  bool _isLoading = false;
  String? _errorMessage;
  
  String? _nameError;
  String? _emailError;
  String? _suburbError;
  
  List<String> _allSuburbs = [];
  List<String> _filteredSuburbs = [];
  final FocusNode _suburbFocusNode = FocusNode();
  final FocusNode _nameFocusNode = FocusNode();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _phoneFocusNode = FocusNode();
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  
  bool _showDuplicateDialog = false;

  @override
  void initState() {
    super.initState();
    _loadSuburbs();
    _suburbController.addListener(_onSuburbChanged);
    _suburbFocusNode.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    _removeOverlay();
    _suburbController.removeListener(_onSuburbChanged);
    _suburbFocusNode.removeListener(_onFocusChanged);
    _nameFocusNode.dispose();
    _emailFocusNode.dispose();
    _suburbFocusNode.dispose();
    _phoneFocusNode.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _suburbController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _loadSuburbs() async {
    try {
      final data = await rootBundle.loadString('assets/text/Australian_Suburbs_and_Localities_Postcodes_Notes.txt');
      final lines = data.split('\n');
      final suburbs = <String>[];
      for (final line in lines) {
        final trimmed = line.trim();
        if (trimmed.startsWith('- ')) {
          final suburb = trimmed.substring(2).split(',')[0].trim();
          if (suburb.isNotEmpty) suburbs.add(suburb);
        }
      }
      setState(() => _allSuburbs = suburbs);
    } catch (e) {
      debugPrint('Error loading suburbs: $e');
    }
  }

  void _onSuburbChanged() {
    final query = _suburbController.text.trim();
    if (query.length >= 3) {
      setState(() {
        _filteredSuburbs = _allSuburbs
            .where((s) => s.toLowerCase().contains(query.toLowerCase()))
            .take(10)
            .toList();
      });
      _showOverlay();
    } else {
      _removeOverlay();
      setState(() => _filteredSuburbs = []);
    }
  }

  void _onFocusChanged() {
    if (!_suburbFocusNode.hasFocus) {
      _removeOverlay();
    }
  }

  void _showOverlay() {
    _removeOverlay();
    if (_filteredSuburbs.isEmpty) return;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        width: 504,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: const Offset(0, 60),
          child: Material(
            elevation: 8,
            borderRadius: BorderRadius.circular(8),
            child: Container(
              constraints: const BoxConstraints(maxHeight: 200),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: _filteredSuburbs.length,
                itemBuilder: (context, index) {
                  final suburb = _filteredSuburbs[index];
                  return MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTapDown: (_) {
                        _suburbController.text = suburb;
                        setState(() => _filteredSuburbs = []);
                        _removeOverlay();
                        _suburbFocusNode.unfocus();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          border: index < _filteredSuburbs.length - 1
                              ? const Border(bottom: BorderSide(color: Color(0xFFE2E8F0)))
                              : null,
                        ),
                        child: Text(suburb, style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF1E293B))),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  bool _validateEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  Future<void> _submit() async {
    setState(() {
      _nameError = null;
      _emailError = null;
      _suburbError = null;
      _errorMessage = null;
    });

    // VALIDATION
    bool hasError = false;
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final suburb = _suburbController.text.trim();

    if (name.isEmpty) {
      setState(() => _nameError = 'Please enter your name.');
      hasError = true;
    }
    if (email.isEmpty) {
      setState(() => _emailError = 'Please enter your email address.');
      hasError = true;
    } else if (!_validateEmail(email)) {
      setState(() => _emailError = 'Please enter a valid email address.');
      hasError = true;
    }
    if (suburb.isEmpty) {
      setState(() => _suburbError = 'Please enter your suburb.');
      hasError = true;
    }

    if (hasError) {
      // Scroll to first error field
      if (_nameError != null) {
        _nameFocusNode.requestFocus();
      } else if (_emailError != null) {
        _emailFocusNode.requestFocus();
      } else if (_suburbError != null) {
        _suburbFocusNode.requestFocus();
      }
      return;
    }

    _removeOverlay();

    // LOADING STATE
    setState(() => _isLoading = true);

    try {
      // CHECK FOR DUPLICATE EMAIL
      final isDuplicate = await WaitlistService.isEmailRegistered(email);
      if (isDuplicate) {
        setState(() {
          _isLoading = false;
          _showDuplicateDialog = true;
        });
        return;
      }

      // INSERT INTO SUPABASE
      await WaitlistService.registerWaitlist(
        name: name,
        email: email.toLowerCase(),
        suburb: suburb,
        phone: _phoneController.text.trim().isNotEmpty ? _phoneController.text.trim() : null,
      );

      if (!mounted) return;
      setState(() => _isLoading = false);
      context.go('/thank-you');
    } catch (e) {
      debugPrint('Registration error: $e');
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = 'Something went wrong. Please try again in a moment.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width <= 768;
    return Container(
      color: Colors.white,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 40,
        vertical: isMobile ? 68 : 88,
      ),
      child: Stack(
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Column(
                children: [
                  Text('GET EARLY ACCESS', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFFF97316), letterSpacing: 1.2)),
                  const SizedBox(height: 12),
                  Text(
                    'Register your interest',
                    style: GoogleFonts.inter(
                      fontSize: isMobile ? 28 : 36,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1E293B),
                      letterSpacing: -0.5,
                      height: 1.7,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 48),
                  Container(
                    width: isMobile ? null : double.infinity,
                    constraints: BoxConstraints(
                      maxWidth: isMobile ? double.infinity : 520,
                    ),
                    margin: isMobile ? const EdgeInsets.symmetric(horizontal: 16) : EdgeInsets.zero,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFFF97316), Color(0xFFFFAA55)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(color: const Color(0xFFF97316).withValues(alpha: 0.25), blurRadius: 48, offset: const Offset(0, 16)),
                        BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 20, offset: const Offset(0, 4)),
                      ],
                    ),
                    padding: const EdgeInsets.all(2),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 16 : 36,
                      vertical: isMobile ? 24 : 40,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Join the Renter Waitlist', style: GoogleFonts.inter(fontSize: 19.2, fontWeight: FontWeight.w800, color: const Color(0xFF1E293B), letterSpacing: -0.3)),
                        const SizedBox(height: 8),
                        Text('No spam. No lock-in. Just first access when spaces open in your area.', style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF64748B))),
                        const SizedBox(height: 32),
                        _buildLabel('Name *'),
                        _buildFormField(
                          controller: _nameController,
                          hint: 'Your full name',
                          focusNode: _nameFocusNode,
                          errorText: _nameError,
                          onChanged: (_) {
                            if (_nameError != null) {
                              setState(() => _nameError = null);
                            }
                          },
                        ),
                        const SizedBox(height: 20),
                        _buildLabel('Email *'),
                        _buildFormField(
                          controller: _emailController,
                          hint: 'your.email@example.com',
                          focusNode: _emailFocusNode,
                          errorText: _emailError,
                          keyboardType: TextInputType.emailAddress,
                          onChanged: (_) {
                            if (_emailError != null) {
                              setState(() => _emailError = null);
                            }
                          },
                        ),
                        const SizedBox(height: 20),
                        _buildLabel('Suburb *'),
                        CompositedTransformTarget(
                          link: _layerLink,
                          child: _buildFormField(
                            controller: _suburbController,
                            hint: 'Start typing suburb name...',
                            focusNode: _suburbFocusNode,
                            errorText: _suburbError,
                            onChanged: (_) {
                              if (_suburbError != null) {
                                setState(() => _suburbError = null);
                              }
                            },
                          ),
                        ),
                        const SizedBox(height: 20),
                        _buildLabel('Phone number (optional)'),
                        _buildFormField(
                          controller: _phoneController,
                          hint: '04XX XXX XXX',
                          focusNode: _phoneFocusNode,
                          keyboardType: TextInputType.phone,
                        ),
                        if (_errorMessage != null) ...[
                          const SizedBox(height: 24),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFEF2F2),
                              border: Border.all(color: const Color(0xFFFECACA)),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              _errorMessage!,
                              style: GoogleFonts.inter(
                                fontSize: 13.5,
                                color: const Color(0xFFDC2626),
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 32),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : _submit,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              elevation: 0,
                              shadowColor: Colors.transparent,
                              disabledBackgroundColor: Colors.transparent,
                            ).copyWith(
                              backgroundColor: WidgetStateProperty.resolveWith((states) => Colors.transparent),
                            ),
                            child: Ink(
                              decoration: BoxDecoration(
                                gradient: _isLoading
                                    ? const LinearGradient(colors: [Color(0xFFFFB770), Color(0xFFFFAA55)])
                                    : const LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [Color(0xFFFFAA55), Color(0xFFF97316)],
                                      ),
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFFF97316).withValues(alpha: 0.4),
                                    blurRadius: 16,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 15),
                                child: _isLoading
                                    ? const Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white))),
                                          SizedBox(width: 12),
                                          Text('Submitting...', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: Colors.white, letterSpacing: 0.3)),
                                        ],
                                      )
                                    : const Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text('Join Renter Waitlist', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: Colors.white, letterSpacing: 0.3)),
                                          SizedBox(width: 8),
                                          Text('→', style: TextStyle(color: Colors.white)),
                                        ],
                                      ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const SizedBox(height: 12),
                        Center(child: Text('🔒 Your details are private.', style: GoogleFonts.inter(fontSize: 12.5, color: const Color(0xFF64748B).withValues(alpha: 0.65)))),
                      ],
                    ),
                  ),
                  ),
                ],
              ),
            ),
          ),
          if (_showDuplicateDialog) _buildDuplicatePopup(),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(
      text,
      style: GoogleFonts.inter(
        fontSize: 13.5,
        fontWeight: FontWeight.w600,
        color: const Color(0xFF1E293B),
        letterSpacing: 0.1,
      ),
    ),
  );

  Widget _buildFormField({
    required TextEditingController controller,
    required String hint,
    FocusNode? focusNode,
    String? errorText,
    TextInputType? keyboardType,
    void Function(String)? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ValidatedTextField(
          controller: controller,
          hint: hint,
          focusNode: focusNode,
          hasError: errorText != null,
          keyboardType: keyboardType,
          onChanged: onChanged,
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              errorText,
              style: GoogleFonts.inter(
                fontSize: 12.5,
                color: const Color(0xFFEF4444),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildDuplicatePopup() {
    final isMobile = MediaQuery.of(context).size.width <= 768;
    return Positioned.fill(
      child: GestureDetector(
        onTap: _closeDuplicatePopup,
        child: Container(
          color: Colors.black.withValues(alpha: 0.5),
          alignment: Alignment.center,
          padding: const EdgeInsets.all(16),
          child: GestureDetector(
            onTap: () {}, // Prevent tap from closing when clicking popup itself
            child: TweenAnimationBuilder<double>(
              duration: const Duration(milliseconds: 200),
              tween: Tween(begin: 0.95, end: 1.0),
              builder: (context, scale, child) => Transform.scale(
                scale: scale,
                child: Opacity(
                  opacity: ((scale - 0.95) / 0.05).clamp(0.0, 1.0),
                  child: child,
                ),
              ),
              child: Container(
                width: isMobile ? double.infinity : 400,
                constraints: const BoxConstraints(maxWidth: 400),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(isMobile ? 14 : 16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.18),
                      blurRadius: 64,
                      offset: const Offset(0, 24),
                    ),
                  ],
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 20 : 28,
                  vertical: isMobile ? 28 : 36,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('⚠️', style: TextStyle(fontSize: 40)),
                    const SizedBox(height: 14),
                    Text(
                      'Already Registered',
                      style: GoogleFonts.inter(
                        fontSize: 19.2,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF1E293B),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'This email is already on our renter waitlist. No need to register again — we will be in touch when spaces open in your area!',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: const Color(0xFF64748B),
                        height: 1.7,
                      ),
                      textAlign: TextAlign.center,
                      softWrap: true,
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _closeDuplicatePopup,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF97316),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          'OK, Got It',
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                      ),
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

  void _closeDuplicatePopup() {
    setState(() => _showDuplicateDialog = false);
  }
}

class _ValidatedTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final FocusNode? focusNode;
  final bool hasError;
  final TextInputType? keyboardType;
  final void Function(String)? onChanged;

  const _ValidatedTextField({
    required this.controller,
    required this.hint,
    this.focusNode,
    this.hasError = false,
    this.keyboardType,
    this.onChanged,
  });

  @override
  State<_ValidatedTextField> createState() => _ValidatedTextFieldState();
}

class _ValidatedTextFieldState extends State<_ValidatedTextField> {
  late FocusNode _internalFocusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _internalFocusNode = widget.focusNode ?? FocusNode();
    _internalFocusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _internalFocusNode.removeListener(_onFocusChange);
    if (widget.focusNode == null) {
      _internalFocusNode.dispose();
    }
    super.dispose();
  }

  void _onFocusChange() {
    setState(() => _isFocused = _internalFocusNode.hasFocus);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: _isFocused
            ? [
                BoxShadow(
                  color: const Color(0xFFF97316).withValues(alpha: 0.1),
                  blurRadius: 0,
                  spreadRadius: 4,
                  offset: Offset.zero,
                ),
              ]
            : null,
      ),
      child: TextField(
        controller: widget.controller,
        focusNode: _internalFocusNode,
        keyboardType: widget.keyboardType,
        onChanged: widget.onChanged,
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: GoogleFonts.inter(
            color: const Color(0xFFCBD5E1),
            fontSize: 16,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          filled: true,
          fillColor: const Color(0xFFFFFFFF),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: widget.hasError ? const Color(0xFFEF4444) : const Color(0xFFE2E8F0),
              width: widget.hasError ? 2 : 1.5,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: widget.hasError ? const Color(0xFFEF4444) : const Color(0xFFE2E8F0),
              width: widget.hasError ? 2 : 1.5,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: widget.hasError ? const Color(0xFFEF4444) : const Color(0xFFF97316),
              width: widget.hasError ? 2 : 1.5,
            ),
          ),
        ),
        style: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: const Color(0xFF1E293B),
        ),
      ),
    );
  }
}

