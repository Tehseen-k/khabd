import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final bool isWide;
  final int? selectedSubTab;
  final ValueChanged<int>? onSubTabSelect;
  
  const Sidebar({
    Key? key, 
    required this.selectedIndex, 
    required this.onSelect, 
    this.isWide = true,
    this.selectedSubTab,
    this.onSubTabSelect,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final navItems = [
      'Dashboard',
      'Users',
      'Restaurant',
      'Promotion',
      'Active Sessions',
      'Terms & conditions',
      'Privacy policy',
    ];
    
    final promotionSubTabs = [
      'Banner ad',
      'Pop up ad', 
      'Sponsor',
    ];
    
    return Container(
      width: isWide ? 260 : 64,
      color: const Color(0xFF323b40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: isWide ? 0 : 16),
          // Logo
          SizedBox(
            width: isWide ? 150 : 40,
            child: Image.asset('assets/logo.png'),
          ),
       //   SizedBox(height: isWide ? 0 : 16),
          // User avatar and name
          CircleAvatar(
            radius: isWide ? 40 : 20,
            backgroundColor: Color(0xFFc89849),
            child: CircleAvatar(
              radius: isWide ? 34 : 18,
              backgroundImage: AssetImage('assets/logo.png'), // Replace with user avatar asset if available
            ),
          ),
          if (isWide) ...[
            const SizedBox(height: 12),
            const Text(
              'Mohsin Zulfiqar',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 32),
          ],
          // Navigation
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: MediaQuery.of(context).size.width * 0.02),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: navItems.length,
                itemBuilder: (context, i) {
                  final selected = i == selectedIndex;
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () => onSelect(i),
                        child: Container(
                          color: Colors.transparent,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                width: 4,
                                height: 44,
                                margin: EdgeInsets.only(left: isWide ? 24 : 8, right: 12),
                                decoration: BoxDecoration(
                                  color: selected ? const Color(0xFFc89849) : Colors.transparent,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              if (isWide)
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 0),
                                  child: Text(
                                    navItems[i],
                                    style: TextStyle(
                                      color: selected ? const Color(0xFFc89849) : Colors.white,
                                      fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                                      fontSize: 17,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              if (!isWide)
                                Icon(
                                  _sidebarIcon(i),
                                  color: selected ? const Color(0xFFc89849) : Colors.white,
                                  size: 28,
                                ),
                            ],
                          ),
                        ),
                      ),
                      // Show sub-tabs for promotion when selected and wide
                      if (i == 3 && selected && isWide)
                        ...List.generate(promotionSubTabs.length, (subTabIndex) {
                          final subSelected = selectedSubTab == subTabIndex;
                          return InkWell(
                            onTap: () => onSubTabSelect?.call(subTabIndex),
                            child: Container(
                              color: Colors.transparent,
                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const SizedBox(width: 16),
                                  Icon(Icons.circle, size: 8, color: subSelected ? const Color(0xFFc89849) : Colors.white54),
                                  const SizedBox(width: 10),
                                  Text(
                                    promotionSubTabs[subTabIndex],
                                    style: TextStyle(
                                      color: subSelected ? const Color(0xFFc89849) : Colors.white,
                                      fontWeight: subSelected ? FontWeight.w700 : FontWeight.w400,
                                      fontSize: 16,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                    ],
                  );
                },
              ),
            ),
          ),
          // Logout
          Container(margin: EdgeInsets.symmetric(horizontal: 15,vertical: 10), height: 2,color: Colors.white.withOpacity(0.50),),
          Padding(
            padding: EdgeInsets.only(bottom: isWide ? 32.0 : 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.logout, color: Colors.white, size: isWide ? 28 : 22),
                if (isWide) ...[
                  
                  const SizedBox(width: 12,height: 10,),
                  const Text(
                    'Log out',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  
  }

  IconData _sidebarIcon(int i) {
    switch (i) {
      case 0:
        return Icons.dashboard_outlined;
      case 1:
        return Icons.people_outline;
      case 2:
        return Icons.storefront_outlined;
      case 3:
        return Icons.local_offer_outlined;
      case 4:
        return Icons.computer_outlined;
      case 5:
        return Icons.description_outlined;
      case 6:
        return Icons.privacy_tip_outlined;
      default:
        return Icons.circle;
    }
  }
} 