import 'package:flutter/material.dart';
import 'widgets/sidebar.dart';
import 'widgets/dashboard_header.dart';
import 'widgets/stat_card.dart';
import 'widgets/earning_chart.dart';
import 'widgets/top_user_list.dart';
import 'widgets/new_restaurant_table.dart';
import 'users_screen.dart';
import 'restaurant_screen.dart';
import 'promotion_screen.dart';
import 'active_sessions_screen.dart';
import 'policy_editable_screen.dart';
import 'restaurant_detail_view.dart';
import 'promotion_detail_view.dart';
import 'sponsor_detail_view.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  int _selectedSubTab = 0;
  
  // Detail view state
  bool _showingRestaurantDetail = false;
  bool _showingPromotionDetail = false;
  bool _showingSponsorDetail = false;
  Map<String, dynamic>? _selectedRestaurantData;
  Map<String, String>? _selectedPromotionData;
  Map<String, dynamic>? _selectedSponsorData;

  static const String _termsText = '''Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.''';
  static const String _privacyText = '''Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.''';

  void _onNavSelect(int index) {
    setState(() {
      _selectedIndex = index;
      _selectedSubTab = 0; // Reset sub-tab when changing main tab
      // Reset detail views when changing tabs
      _showingRestaurantDetail = false;
      _showingPromotionDetail = false;
      _showingSponsorDetail = false;
    });
  }

  void _onSubTabSelect(int subTabIndex) {
    setState(() {
      _selectedSubTab = subTabIndex;
    });
  }

  void _showRestaurantDetail(Map<String, dynamic> restaurantData) {
    setState(() {
      _selectedRestaurantData = restaurantData;
      _showingRestaurantDetail = true;
    });
  }

  void _showPromotionDetail(Map<String, String> promotionData) {
    setState(() {
      _selectedPromotionData = promotionData;
      _showingPromotionDetail = true;
    });
  }

  void _showSponsorDetail(Map<String, dynamic> sponsorData) {
    setState(() {
      _selectedSponsorData = sponsorData;
      _showingSponsorDetail = true;
    });
  }

  void _hideRestaurantDetail() {
    setState(() {
      _showingRestaurantDetail = false;
      _selectedRestaurantData = null;
    });
  }

  void _hidePromotionDetail() {
    setState(() {
      _showingPromotionDetail = false;
      _selectedPromotionData = null;
    });
  }

  void _hideSponsorDetail() {
    setState(() {
      _showingSponsorDetail = false;
      _selectedSponsorData = null;
    });
  }

  Widget _getCurrentContent(bool isWide) {
    // Show restaurant detail if active
    if (_showingRestaurantDetail && _selectedRestaurantData != null) {
      return RestaurantDetailView(
        restaurant: _selectedRestaurantData!,
        onBack: _hideRestaurantDetail,
      );
    }
    
    // Show promotion detail if active
    if (_showingPromotionDetail && _selectedPromotionData != null) {
      return PromotionDetailView(
        promotion: _selectedPromotionData!,
        onBack: _hidePromotionDetail,
      );
    }

    // Show sponsor detail if active
    if (_showingSponsorDetail && _selectedSponsorData != null) {
      return SponsorDetailView(
        sponsor: _selectedSponsorData!,
        onBack: _hideSponsorDetail,
      );
    }

    // Show normal content based on selected index
    switch (_selectedIndex) {
      case 0:
        return _DashboardMainContent(isWide: isWide);
      case 1:
        return const UsersScreen();
      case 2:
        return RestaurantScreen(onShowDetail: _showRestaurantDetail);
      case 3:
        return PromotionScreen(
          selectedSubTab: _selectedSubTab,
          onShowDetail: _showPromotionDetail,
          onShowSponsorDetail: _showSponsorDetail,
        );
      case 4:
        return const ActiveSessionsScreen();
      case 5:
        return PolicyEditableScreen(title: 'Terms & conditions', initialText: _termsText);
      case 6:
        return PolicyEditableScreen(title: 'Privacy policy', initialText: _privacyText);
      default:
        return _DashboardMainContent(isWide: isWide);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 1100;
          return Row(
            children: [
              Sidebar(
                selectedIndex: _selectedIndex,
                onSelect: _onNavSelect,
                isWide: isWide,
                selectedSubTab: _selectedIndex == 3 ? _selectedSubTab : null,
                onSubTabSelect: _selectedIndex == 3 ? _onSubTabSelect : null,
              ),
              Container(
                width: 3,
                height: MediaQuery.of(context).size.height,
                color: Colors.white.withOpacity(0.4),
                margin: const EdgeInsets.only(right: 0),
              ),
              Expanded(
                child: _getCurrentContent(isWide),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _DashboardMainContent extends StatelessWidget {
  final bool isWide;
  const _DashboardMainContent({Key? key, required this.isWide}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: isWide ? 0 : 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DashboardHeader(),
            const SizedBox(height: 32),
            Padding(
              padding: EdgeInsets.only(left: 30),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  StatCard(
                    icon: Icons.person_outline,
                    iconBgColor: const Color(0xFF2196F3),
                    title: 'Total Users',
                    value: '75042',
                    date: 'May 2022',
                    trend: '+',
                    trendColor: const Color(0xFFc89849),
                    trendText: '+55% last month',
                    cardBgColor: Colors.white,
                  ),
                  StatCard(
                    icon: Icons.storefront_outlined,
                    iconBgColor: const Color(0xFFc89849),
                    title: 'Total Restaurant',
                    value: '2540',
                    date: 'May 2022',
                    trend: '-',
                    trendColor: Colors.red,
                    trendText: '+12% last month',
                    cardBgColor: Colors.white,
                  ),
                  StatCard(
                    icon: Icons.attach_money,
                    iconBgColor: const Color(0xFF4CAF50),
                    title: 'Avg Revenue',
                    value: '\u00002,300',
                    date: 'May 2022',
                    trend: '+',
                    trendColor: const Color(0xFF4CAF50),
                    trendText: '+210% last month',
                    cardBgColor: Colors.white,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 0),
            isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 3,
                        child: EarningChart(),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.3,
                        child: TopUserList(),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      EarningChart(),
                      TopUserList(),
                    ],
                  ),
            NewRestaurantTable(),
          ],
        ),
      ),
    );
  }
}

class _StubScreen extends StatelessWidget {
  final String title;
  const _StubScreen({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF323b40),
      child: Center(
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
