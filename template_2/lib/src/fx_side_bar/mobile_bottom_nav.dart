// import 'package:core_app/src/models/view/side_bar_nav_model.dart';
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';

// /// Mobile bottom navigation bar that shows the first 5 main navigation items
// /// from the sidebar configuration (dashboard, wallets, trading account, statements, partners)
// class MobileBottomNav extends StatelessWidget {
//   final List<SidebarItemModel> items;
//   final Map<String, String> targetToRoute;
//   final String currentRoute;
//   final Color backgroundColor;
//   final Color activeColor;
//   final Color inactiveColor;

//   const MobileBottomNav({
//     super.key,
//     required this.items,
//     required this.targetToRoute,
//     required this.currentRoute,
//     this.backgroundColor = Colors.white,
//     this.activeColor = Colors.black,
//     this.inactiveColor = Colors.grey,
//   });

//   @override
//   Widget build(BuildContext context) {
//     // Only show first 5 items in bottom nav
//     final navItems = items.take(3).toList();

//     return Container(
//       decoration: BoxDecoration(
//         color: backgroundColor,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.1),
//             blurRadius: 8,
//             offset: const Offset(0, -2),
//           ),
//         ],
//       ),
//       child: SafeArea(
//         child: Container(
//           height: 60,
//           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: navItems.asMap().entries.map((entry) {
//               final item = entry.value;
//               final target = (item.targetKey == null || item.targetKey!.isEmpty)
//                   ? item.id
//                   : item.targetKey!;

//               final routePath = targetToRoute[target];
//               final isActive =
//                   routePath != null && currentRoute.startsWith(routePath);

//               return _NavItem(
//                 item: item,
//                 iconData: item.iconData ?? Icons.home_outlined,
//                 isActive: isActive,
//                 activeColor: activeColor,
//                 inactiveColor: inactiveColor,
//                 onTap: () {
//                   if (routePath != null) {
//                     context.go(routePath);
//                   }
//                 },
//               );
//             }).toList(),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _NavItem extends StatelessWidget {
//   final SidebarItemModel item;
//   final bool isActive;
//   final VoidCallback onTap;
//   final IconData iconData;
//   final Color activeColor;
//   final Color inactiveColor;

//   const _NavItem({
//     required this.item,
//     required this.isActive,
//     required this.onTap,
//     required this.iconData,
//     required this.activeColor,
//     required this.inactiveColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     // final iconData = IconHelper.getIconFromModel(item);
//     // final color = isActive ? FyTheme.blue500 : FyTheme.black400;

//     return Expanded(
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(8),
//         child: Container(
//           padding: const EdgeInsets.symmetric(vertical: 4),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               // FyImage(image: iconData, color: color, width: 24, height: 24),
//               Icon(
//                 iconData,
//                 color: isActive ? activeColor : inactiveColor,
//               ),
//               const SizedBox(height: 1),
//               Text(
//                 _getShortLabel(item.title),
//                 style: TextStyle(
//                   fontSize: 10,
//                   fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
//                   color: isActive ? activeColor : inactiveColor,
//                 ),
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   /// Shorten labels for mobile view
//   String _getShortLabel(String title) {
//     // Map long titles to shorter versions for mobile
//     final shortLabels = {
//       'Home': 'Home',
//       'Settings': 'Settings',
//       'Notifications': 'Notifications',
//     };

//     return shortLabels[title] ?? title;
//   }
// }
