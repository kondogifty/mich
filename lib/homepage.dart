import 'package:flutter/material.dart';
import 'package:mich/main.dart';
import 'package:mich/practical2.dart';
import 'package:mich/practical3.dart';
import 'package:mich/practical4.dart';

import 'Practical5.dart';
import 'Practical6.dart';


class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage>
    with SingleTickerProviderStateMixin {

  // ─── THEME ─────────────────────────────────────────
  static const Color _navy = Color(0xFF0A1628);
  static const Color _navyMid = Color(0xFF112240);
  static const Color _primaryBlue = Color(0xFF1565C0);
  static const Color _accentGold = Color(0xFFFFC857);
  static const Color _accentBlue = Color(0xFF4FC3F7);
  static const Color _bgPage = Color(0xFFF4F7FB);
  static const Color _cardWhite = Color(0xFFFFFFFF);
  static const Color _textDark = Color(0xFF0A1628);
  static const Color _successGreen = Color(0xFF2ECC71);
  static const Color _dangerRed = Color(0xFFE74C3C);

  // ─── HARDCODED DATA ─────────────────────────────────
  String _name = "Gifty Kondo";
  String _department = "Computer Engineering";
  String _studentId = "001";

  // ─── PROJECT STATISTICS ────────────────────────────
  int totalProjects = 2;
  int completedProjects = 0;
  int pendingProjects = 2;

  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _fadeAnim = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOut,
    );

    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animController,
        curve: Curves.easeOut,
      ),
    );

    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _navigate(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  // ─── HEADER ────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_navy, _navyMid],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(36),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x44000000),
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: FadeTransition(
          opacity: _fadeAnim,
          child: SlideTransition(
            position: _slideAnim,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ─── TOP ROW ───────────────────────
                  Row(
                    children: [

                      // Avatar
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [
                              _accentGold,
                              Color(0xFFFFE082),
                            ],
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 30,
                          backgroundColor: _navyMid,
                          child: Text(
                            _name[0].toUpperCase(),
                            style: const TextStyle(
                              color: _accentGold,
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Text(
                                  "Welcome back",
                                  style: TextStyle(
                                    color: Color(0xFF8BAFC7),
                                    fontSize: 12,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Text("👋"),
                              ],
                            ),

                            const SizedBox(height: 4),

                            Text(
                              _name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),

                            const SizedBox(height: 2),

                            Text(
                              _department,
                              style: const TextStyle(
                                color: Color(0xFF607D9B),
                                fontSize: 11.5,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Student ID
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.12),
                          ),
                        ),
                        child: Column(
                          children: [
                            const Text(
                              "ID",
                              style: TextStyle(
                                color: Color(0xFF8BAFC7),
                                fontSize: 9,
                              ),
                            ),

                            const SizedBox(height: 2),

                            Text(
                              _studentId,
                              style: const TextStyle(
                                color: _accentGold,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ─── PROJECT CARDS ─────────────────
                  Row(
                    children: [

                      _buildMiniStatCard(
                        "Projects",
                        totalProjects.toString(),
                        _accentBlue,
                      ),

                      const SizedBox(width: 10),

                      _buildMiniStatCard(
                        "Completed",
                        completedProjects.toString(),
                        _successGreen,
                      ),

                      const SizedBox(width: 10),

                      _buildMiniStatCard(
                        "Pending",
                        pendingProjects.toString(),
                        _dangerRed,
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  // ─── STATUS PILLS ──────────────────
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [

                      _buildStatusPill(
                        Icons.folder_copy_outlined,
                        "Projects: $totalProjects",
                        _accentBlue,
                      ),

                      _buildStatusPill(
                        Icons.check_circle_outline,
                        "Completed: $completedProjects",
                        _successGreen,
                      ),

                      _buildStatusPill(
                        Icons.pending_actions_outlined,
                        "Pending: $pendingProjects",
                        _dangerRed,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ─── MINI CARD ─────────────────────────────────────
  Widget _buildMiniStatCard(
      String label,
      String value,
      Color accent,
      ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 10,
        ),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.07),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: accent.withOpacity(0.25),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                color: accent.withOpacity(0.8),
                fontSize: 9.5,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              value,
              style: TextStyle(
                color: accent,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── STATUS PILL ───────────────────────────────────
  Widget _buildStatusPill(
      IconData icon,
      String text,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: color.withOpacity(0.25),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 12,
            color: color,
          ),

          const SizedBox(width: 5),

          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ─── SECTION TITLE ─────────────────────────────────
  Widget _buildSectionLabel(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 14,
        top: 4,
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 18,
            decoration: BoxDecoration(
              color: _primaryBlue,
              borderRadius: BorderRadius.circular(4),
            ),
          ),

          const SizedBox(width: 10),

          Text(
            title,
            style: const TextStyle(
              color: _textDark,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  // ─── GRID ──────────────────────────────────────────
  Widget _buildGrid() {

    final cards = [
      _CardData(
        "Practicals 1",
        Icons.menu_book_rounded,
        Practical1(),
        const Color(0xFF1565C0),
        const Color(0xFF42A5F5),
      ),

      _CardData(
        "Practicals 2",
        Icons.menu_book_rounded,
        Fausty(),
        const Color(0xFF1565C0),
        const Color(0xFF42A5F5),
      ),

      _CardData(
        "Practicals 3",
        Icons.menu_book_rounded,
        Practical3(),
        const Color(0xFF1565C0),
        const Color(0xFF42A5F5),
      ),

      _CardData(
        "Practicals 4",
        Icons.menu_book_rounded,
        Practical4(),
        const Color(0xFF1565C0),
        const Color(0xFF42A5F5),
      ),


      _CardData(
        "Practicals 5",
        Icons.menu_book_rounded,
        Practical5(),
        const Color(0xFF1565C0),
        const Color(0xFF42A5F5),
      ),

      _CardData(
        "Practicals 6",
        Icons.menu_book_rounded,
        Practical6(),
        const Color(0xFF1565C0),
        const Color(0xFF42A5F5),
      ),


    ];

    return Expanded(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 22, 18, 30),
        child: FadeTransition(
          opacity: _fadeAnim,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              _buildSectionLabel("PRACTICALS"),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.15,
                ),
                itemCount: cards.length,
                itemBuilder: (ctx, i) {
                  return _buildCard(cards[i]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── CARD ──────────────────────────────────────────
  Widget _buildCard(_CardData card) {
    return GestureDetector(
      onTap: () => _navigate(context, card.page),
      child: Container(
        decoration: BoxDecoration(
          color: _cardWhite,
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 16,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [

            // Decorative circles
            Positioned(
              right: -14,
              top: -14,
              child: Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: card.accent.withOpacity(0.08),
                ),
              ),
            ),

            Positioned(
              right: 8,
              bottom: -20,
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: card.accent.withOpacity(0.05),
                ),
              ),
            ),

            // Card content
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          card.color,
                          card.accent,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      card.icon,
                      size: 22,
                      color: Colors.white,
                    ),
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        card.title,
                        style: const TextStyle(
                          color: _textDark,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),

                      const SizedBox(height: 2),

                      Row(
                        children: [
                          Text(
                            "View",
                            style: TextStyle(
                              color: card.color,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(width: 3),

                          Icon(
                            Icons.arrow_forward_rounded,
                            size: 11,
                            color: card.color,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── BUILD ─────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgPage,
      body: Column(
        children: [
          _buildHeader(),
          _buildGrid(),
        ],
      ),
    );
  }
}

// ─── CARD DATA CLASS ────────────────────────────────
class _CardData {
  final String title;
  final IconData icon;
  final Widget page;
  final Color color;
  final Color accent;

  const _CardData(
      this.title,
      this.icon,
      this.page,
      this.color,
      this.accent,
      );
}