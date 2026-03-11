import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';

// [10] FOOTER
class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width <= 768;
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F172A), Color(0xFF1E293B), Color(0xFF0F172A)],
        ),
        border: Border(top: BorderSide(color: Color(0xFFF97316), width: 1)),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 40,
        vertical: isMobile ? 24 : 48,
      ),
      child: isMobile
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SvgPicture.asset('assets/images/tsr-logo-full.svg', height: 28),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                '© 2025 Tradie Space Rent',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: Colors.white.withValues(alpha: 0.5),
                ),
                softWrap: true,
              ),
              const SizedBox(height: 4),
              Text(
                'hello@tradiespacerent.com.au',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: const Color(0xFFF97316),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 14,
                runSpacing: 8,
                children: [
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero),
                      child: Text('Contact', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFFF97316), fontWeight: FontWeight.w500)),
                    ),
                  ),
                ],
              ),
            ],
          )
        : Row(
            children: [
              Row(
                children: [
                  SvgPicture.asset('assets/images/tsr-logo-full.svg', height: 40),
                  const SizedBox(width: 10),
                ],
              ),
              const Spacer(),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('© 2025 Tradie Space Rent', style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withValues(alpha: 0.5))),
                  const SizedBox(height: 4),
                  Text('hello@tradiespacerent.com.au', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFFF97316), fontWeight: FontWeight.w500)),
                ],
              ),
              const Spacer(),
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: TextButton(onPressed: () {}, child: Text('Contact', style: GoogleFonts.inter(color: const Color(0xFFF97316), fontWeight: FontWeight.w500))),
              ),
            ],
          ),
    );
  }
}
