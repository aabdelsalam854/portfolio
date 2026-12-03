import 'package:material_ui/material_ui.dart';

import '../core/app_colors.dart';
import '../models/portfolio_models.dart';

/// Personal and contact details from Ahmed's CV.
abstract final class Profile {
  static const name = 'Ahmed Abdelsalam';
  static const role = 'Flutter Developer';
  static const email = 'aabdelsalam854@gmail.com';
  static const phone = '01065656764';
  static const whatsappUrl = 'https://wa.me/201065656764';
  static const facebookUrl = 'https://www.facebook.com/ahmed.abdelslam.191959';
  static const linkedinUrl =
      'https://www.linkedin.com/in/ahmed-abdelsalam-b96588229/';
  static const github = 'github.com/aabdelsalam854';
  static const githubUrl = 'https://github.com/aabdelsalam854';
  static const location = 'Kafr El Sheikh, Egypt';
}

const heroStats = [
  HeroStat(
    label: 'EXPERIENCE',
    value: '2+',
    caption: 'years building Flutter apps',
    icon: Icons.work_history,
    labelColor: AppColors.primary,
    captionColor: AppColors.tertiary,
  ),
  HeroStat(
    label: 'PLATFORMS',
    value: '4',
    caption: 'Mobile, tablet, web & kiosk',
    icon: Icons.devices,
    labelColor: AppColors.secondary,
    captionColor: AppColors.onVariant,
  ),
  HeroStat(
    label: 'ARCHITECTURE',
    value: 'Offline',
    caption: 'Offline-first POS operations',
    icon: Icons.sync,
    labelColor: AppColors.primary,
    captionColor: AppColors.secondary,
  ),
  HeroStat(
    label: 'REAL-TIME',
    value: 'WebSocket',
    caption: 'POS device synchronization',
    icon: Icons.wifi,
    labelColor: AppColors.tertiary,
    captionColor: AppColors.onVariant,
  ),
];

const projects = [
  Project(
    title: 'Themar Cashier',
    subtitle: 'Restaurant & Café POS',
    icon: Icons.point_of_sale,
    accent: AppColors.primary,
    badge: 'Enterprise POS',
    badgeIcon: Icons.storefront,
    bannerLeft: 'OFFLINE-FIRST • REAL-TIME',
    bannerRight: 'ZATCA',
    summary: 'Master–Client POS across four platforms',
    description:
        'A restaurant and café POS system with synchronized devices, order and table management, delivery, reporting, cashier shifts, role-based access, and Saudi e-invoicing support.',
    tags: [
      'Flutter / Dart',
      'BLoC / Cubit',
      'Clean Architecture',
      'Shelf + WebSocket',
      'Isar Offline-First',
      'NearPay',
      'ESC/POS Printing',
      'KDS / CDS',
    ],
    images: [
      'assets/images/themarcacher1.webp',
      'assets/images/themarcacher2.webp',
      'assets/images/themarcacher3.webp',
      'assets/images/themarcacher4.webp',
      'assets/images/themarcacher5.webp',
    ],
    links: [
      ProjectLink(
        label: 'Google Play',
        url: 'https://play.google.com/store/apps/details?id=com.themar.cashierApp&hl=ar',
      ),
    ],
  ),
  Project(
    title: 'ثمار KDS – شاشة المطبخ',
    subtitle: 'Kitchen Display System',
    icon: Icons.restaurant_menu,
    accent: AppColors.tertiary,
    badge: 'Restaurant App',
    badgeIcon: Icons.restaurant,
    bannerLeft: 'KITCHEN DISPLAY SYSTEM',
    bannerRight: 'GOOGLE PLAY',
    summary: 'Kitchen display system for Themar',
    description:
        'Themar KDS kitchen display app for restaurant operations.',
    tags: ['KDS', 'Themar'],
    images: [
      'assets/images/themarkds1.webp',
      'assets/images/themarKds2.webp',
    ],
    links: [
      ProjectLink(
        label: 'Google Play',
        url: 'https://play.google.com/store/apps/details?id=com.themar.kds',
      ),
    ],
  ),
  Project(
    title: 'SportsTeamManager',
    subtitle: 'Team & Club Management',
    icon: Icons.sports_soccer,
    accent: AppColors.secondary,
    badge: 'Sports App',
    badgeIcon: Icons.groups,
    bannerLeft: 'TEAMS • MATCHES • TRAINING',
    bannerRight: 'iOS / ANDROID',
    summary: 'One place for team operations',
    description:
        'A mobile app for coaches, players, and managers to coordinate schedules, training, contracts, attendance with biometric login, injuries, warnings, club events, and notifications.',
    tags: ['Flutter', 'Team Management', 'Match Schedules', 'Biometric Login', 'Notifications'],
    images: [
      'assets/images/SportTeamManager1.webp',
      'assets/images/SportTeamManager2.webp',
    ],
    links: [
      ProjectLink(
        label: 'App Store',
        url:
            'https://apps.apple.com/eg/app/sptmmanger-%D9%85%D8%AF%D9%8A%D8%B1-%D8%A7%D9%84%D9%81%D8%B1%D9%82-%D8%A7%D9%84%D8%B1%D9%8A%D8%A7%D8%B6%D9%8A%D9%87/id6642665097',
      ),
      ProjectLink(
        label: 'Google Play',
        url: 'https://play.google.com/store/apps/details?id=com.group.SportsTmManeger',
      ),
    ],
  ),
  Project(
    title: 'Chefaay',
    subtitle: 'Healthcare & Nutrition',
    icon: Icons.health_and_safety,
    accent: AppColors.tertiary,
    badge: 'Health App',
    badgeIcon: Icons.favorite,
    bannerLeft: 'PERSONALIZED WELLNESS',
    bannerRight: 'MOBILE',
    summary: 'Care plans with specialist support',
    description:
        'A health app connecting people with healthcare specialists through personalized diet plans, hydration and meal reminders, and real-time in-app chat.',
    tags: ['Flutter', 'Healthcare', 'Diet Planning', 'Reminders', 'Real-Time Chat'],
    images: [
      'assets/images/Chefaay1.webp',
      'assets/images/Chefaay2.webp',
      'assets/images/Chefaay3.webp',
      'assets/images/Chefaay4.webp',
      'assets/images/Chefaay5.webp',
      'assets/images/Chefaay6.webp',
      'assets/images/Chefaay7.webp',
      'assets/images/Chefaay8.webp',
    ],
    links: [
      ProjectLink(
        label: 'Google Play',
        url: 'https://play.google.com/store/apps/details?id=com.chefaay.app',
      ),
    ],
  ),
  Project(
    title: 'Trent',
    subtitle: 'Saudi Marketplace',
    icon: Icons.store_mall_directory,
    accent: AppColors.primary,
    badge: 'Marketplace',
    badgeIcon: Icons.shopping_bag,
    bannerLeft: 'BUY • SELL • RENT',
    bannerRight: 'SAUDI ARABIA',
    summary: 'New and used goods in one marketplace',
    description:
        'A local marketplace where people can buy, sell, or rent new and used products, with listings created by the community.',
    tags: ['Flutter', 'Marketplace', 'E-Commerce', 'Product Listings', 'Cross-Platform'],
    images: [
      'assets/images/trent1.webp',
      'assets/images/trent2.webp',
      'assets/images/trent3.webp',
      'assets/images/trent4.webp',
      'assets/images/trent5.png',
      'assets/images/trent6.png',
    ],
    links: [
      ProjectLink(label: 'Website', url: 'https://trent.sa/'),
      ProjectLink(
        label: 'Google Play',
        url:
            'https://play.google.com/store/apps/details?id=com.texifytech.trentapp.sa&pcampaignid=web_share',
      ),
      ProjectLink(
        label: 'App Store',
        url: 'https://apps.apple.com/eg/app/trent/id6747688830?l=ar',
      ),
    ],
  ),
  Project(
    title: 'Home AV',
    subtitle: 'Furniture Discovery',
    icon: Icons.chair_alt,
    accent: AppColors.secondary,
    badge: 'E-Commerce',
    badgeIcon: Icons.weekend,
    bannerLeft: 'ROOM-BASED RECOMMENDATIONS',
    bannerRight: 'MOBILE',
    summary: 'Furniture recommendations for your room',
    description:
        'A furniture shopping app that uses a room image and dimensions to guide product recommendations, selection, payment, and email confirmation.',
    tags: ['Flutter', 'E-Commerce', 'Image Upload', 'Product Recommendations', 'Payments'],
    links: [
      ProjectLink(
        label: 'GitHub',
        url: 'https://github.com/aabdelsalam854/home_Av_lolo_app',
      ),
    ],
  ),
];

const skillCategories = [
  SkillCategory(
    title: 'Flutter Development',
    description: 'Cross-platform apps with adaptive layouts for phones, tablets, web, and kiosks.',
    badge: 'CORE',
    icon: Icons.flutter_dash,
    color: AppColors.primary,
    chips: ['Flutter', 'Dart', 'BLoC', 'Cubit', 'Responsive UI'],
  ),
  SkillCategory(
    title: 'Architecture & Data',
    description: 'Maintainable app structure and local data that supports offline operation.',
    badge: 'APPLICATIONS',
    icon: Icons.account_tree,
    color: AppColors.tertiary,
    chips: ['Clean Architecture', 'Offline-First', 'Isar', 'REST APIs'],
  ),
  SkillCategory(
    title: 'Realtime & Devices',
    description: 'Device communication and integrations for connected point-of-sale workflows.',
    badge: 'INTEGRATIONS',
    icon: Icons.devices_other,
    color: AppColors.secondary,
    chips: ['Shelf', 'WebSocket', 'Thermal Printers', 'KDS', 'CDS'],
  ),
  SkillCategory(
    title: 'Payments & Delivery',
    description: 'Payment, printing, and e-invoicing integrations for production apps.',
    badge: 'PRODUCTION',
    icon: Icons.payments,
    color: AppColors.primaryContainer,
    chips: ['NearPay', 'ESC/POS', 'Saudi ZATCA', 'Git'],
  ),
];

const jobs = [
  Job(
    initials: 'CS',
    role: 'Flutter Developer',
    project: 'ChaletSpot App • Jordan',
    description:
        'Contributed to the development and maintenance of a chalet and farm booking application serving users across Jordan.',
    color: AppColors.primaryContainer,
    link: ProjectLink(
      label: 'Google Play',
      url: 'https://play.google.com/store/apps/details?id=com.chaletspot.chalet_spot&hl=ar',
    ),
    highlights: [
      'Resolved login issues and improved the authentication flow.',
      'Improved navigation and application usability.',
      'Streamlined the property management flow for adding and editing listings.',
      'Added an approval workflow for newly registered property owners.',
      'Improved property filters for faster, more accurate searches.',
    ],
  ),
];
