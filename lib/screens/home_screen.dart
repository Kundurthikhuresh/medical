import 'package:flutter/material.dart';
import 'doctors_screen.dart';
import 'appointments_screen.dart';
import 'pharmacy_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  late final PageController _pageController;
  final GlobalKey<ProfileScreenState> _profileKey = GlobalKey<ProfileScreenState>();

  // Screens
  late final List<Widget> _screens = [
    const DoctorsScreen(),
    const AppointmentsScreen(),
    const PharmacyScreen(),
    ProfileScreen(key: _profileKey),
  ];

  // Titles
  final List<String> _titles = const [
    "Doctors",
    "My Appointments",
    "Pharmacy",
    "My Profile",
  ];

  // Subtitles
  final List<String> _subTitles = const [
    "Find and book specialist doctors",
    "Manage your appointments",
    "Order medicines online",
    "View your profile & settings",
  ];

  // Colors
  final Color _primaryColor = const Color(0xFF4A6FFF);
  final Color _secondaryColor = const Color(0xFF7B9DFF);
  final Color _backgroundColor = const Color(0xFFF8FAFF);
  final Color _cardColor = Colors.white;
  final Color _inactiveColor = const Color(0xFF9CA3AF);

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: _buildAppBar(),
      body: PageView(
        controller: _pageController,
        physics: const BouncingScrollPhysics(),
        onPageChanged: (index) {
          setState(() => _currentIndex = index);
          // Refresh profile screen when user navigates to it via swipe
          if (index == 3) { // Profile screen is at index 3
            // Use a small delay to ensure the page transition is complete
            Future.delayed(const Duration(milliseconds: 300), () {
              _profileKey.currentState?.refreshData(); // Call refreshData on the ProfileScreen state
            });
          }
        },
        children: _screens,
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  // ===================== APP BAR =====================
  PreferredSizeWidget _buildAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(92),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [_primaryColor, _secondaryColor],
            begin: Alignment.topLeft,
            end: Alignment.topRight,
          ),
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(22),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getAppBarIcon(),
                    color: Colors.white,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _titles[_currentIndex],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _subTitles[_currentIndex],
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.notifications_outlined,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ===================== BOTTOM NAV =====================
  Widget _buildBottomNavigation() {
    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(
            _screens.length,
            (index) => _buildNavItem(index),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index) {
    final bool isSelected = _currentIndex == index;

    return GestureDetector(
      onTap: () {
        _pageController.animateToPage(
          index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
        // Refresh profile screen when user navigates to it
        if (index == 3) { // Profile screen is at index 3
          // Use a small delay to ensure the page transition is complete
          Future.delayed(const Duration(milliseconds: 300), () {
            _profileKey.currentState?.refreshData(); // Call refreshData on the ProfileScreen state
          });
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isSelected ? _primaryColor : Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: Icon(
              _getNavIcon(index),
              size: 20,
              color: isSelected ? Colors.white : _inactiveColor,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            _getNavLabel(index),
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? _primaryColor : _inactiveColor,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ===================== HELPERS =====================
  String _getNavLabel(int index) {
    switch (index) {
      case 0:
        return "Doctors";
      case 1:
        return "Appointments";
      case 2:
        return "Pharmacy";
      case 3:
        return "Profile";
      default:
        return "";
    }
  }

  IconData _getNavIcon(int index) {
    switch (index) {
      case 0:
        return Icons.medical_services_outlined;
      case 1:
        return Icons.calendar_month_outlined;
      case 2:
        return Icons.local_pharmacy_outlined;
      case 3:
        return Icons.person_outline;
      default:
        return Icons.home;
    }
  }

  IconData _getAppBarIcon() {
    switch (_currentIndex) {
      case 0:
        return Icons.medical_services;
      case 1:
        return Icons.calendar_month;
      case 2:
        return Icons.local_pharmacy;
      case 3:
        return Icons.person;
      default:
        return Icons.home;
    }
  }
}
