import 'package:flutter/material.dart';
import 'package:wine_bubbles_now/data/models/add_on.dart';
import 'package:wine_bubbles_now/data/models/booking.dart';


import 'package:wine_bubbles_now/features/admin/ad_banner_management.dart';
import 'package:wine_bubbles_now/features/auth/screens/login_screen.dart';
import 'package:wine_bubbles_now/features/auth/screens/register_screen.dart';
import 'package:wine_bubbles_now/features/book_sommelier/book_sommelier_screen.dart';
import 'package:wine_bubbles_now/features/booking/booking_confirmation_screen.dart';
import 'package:wine_bubbles_now/features/booking/booking_history_screen.dart';
import 'package:wine_bubbles_now/features/cart/cart_screen.dart';

import 'package:wine_bubbles_now/features/profile/edit_profile_screen.dart';
import 'package:wine_bubbles_now/features/splash/splash_screen.dart';
import 'package:wine_bubbles_now/features/subscription/subscription.dart';
import 'package:wine_bubbles_now/features/tastings_near_me/tastings_near_me_screen.dart';
import 'package:wine_bubbles_now/features/wine_farms/wine_farm_list_screen.dart' as list;
import 'package:wine_bubbles_now/features/wine_farms/wine_farm_detail_screen.dart' as detail;
import 'package:wine_bubbles_now/features/admin/admin_dashboard_screen.dart';
import 'package:wine_bubbles_now/features/admin/user_management_screen.dart';
import 'package:wine_bubbles_now/features/admin/booking_management_screen.dart';
import 'package:wine_bubbles_now/features/blog/blog_detail_screen.dart';

import 'package:wine_bubbles_now/features/categories/category_list_screen.dart';
import 'package:wine_bubbles_now/features/home/home_screen.dart';
import 'package:wine_bubbles_now/features/booking/booking_screen.dart';
import 'package:wine_bubbles_now/features/profile/profile_screen.dart';
import 'package:wine_bubbles_now/features/wines/wine_detail_screen.dart';
import 'package:wine_bubbles_now/features/wines/wine_list_screen.dart';
import '../data/models/wine.dart';


import '../features/addons/add_on_detail_screen.dart';
import '../features/addons/add_on_list_screen.dart';
import '../features/auth/screens/forgot_password_screen.dart';
import 'package:wine_bubbles_now/features/wines/wine_detail_screen.dart';


class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String login = '/login';
  static const String register = '/register';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String subscription = '/subscription';
  static const String bookingHistory = '/booking-history';
  static const String wineList = '/wine-list';
  static const String wineFarms = '/wine-farms';
  static const String wineFarmDetail = '/wine_farm_detail';
  static const String wineDetail = '/wine-detail';
  static const String booking = '/booking';
  static const String bookingConfirmation = '/booking-confirmation';
  static const String blog = '/blog';
  static const String blogDetail = '/blog-detail';
  static const String categories = '/categories';
  static const String categoryWines = '/category-wines';
  static const String search = '/search';
  static const String bannerRedirect = '/banner-redirect';
  static const String featuredWines = '/featured-wines';
  static const String adminDashboard = '/admin/dashboard';
  static const String userManagement = '/admin/user-management';
  static const String bookingManagement = '/admin/booking-management';
  static const String adManagement = '/admin/ad-management';
  static const String tastingsNearMe = '/tastings-near-me';
  static const String bookSommelier = '/book-sommelier';
  static const String instantDelivery = '/instant-delivery';
  static const String forgotPassword = '/forgot-password';
  static const String cart = '/cart';
  static const String add_on_list_screen = '/add-ons';
  static const String addOnList = '/add-ons';
  static const String addOnDetail = '/add-ons/detail';
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
    ;


      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case cart:
        return MaterialPageRoute(builder: (_) => const CartScreen());

      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());

      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case editProfile:
        return MaterialPageRoute(builder: (_) => const EditProfileScreen());

      case subscription:
        return MaterialPageRoute(builder: (_) => const SubscriptionScreen());

      case bookingHistory:
        return MaterialPageRoute(builder: (_) => const BookingHistoryScreen());

      case forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());

      case wineFarms:
        return MaterialPageRoute(builder: (_) => const list.WineFarmListScreen());

      case wineFarmDetail:
        final farmId = settings.arguments as int?;
        if (farmId == null) return _errorRoute();
        return MaterialPageRoute(
          builder: (_) => detail.WineFarmDetailScreen(farmId: farmId),
        );



      case bookingConfirmation:
        final booking = settings.arguments as Booking?;
        if (booking == null) {
          return _errorRoute();
        }return MaterialPageRoute(
        builder: (_) => BookingConfirmationScreen(booking: booking),
      );
      case wineDetail:
        final args = settings.arguments as Map<String, dynamic>?;
        if (args == null || !args.containsKey('wine') || args['wine'] is! Wine) {
          return _errorRoute(); // You could show a "Not Found" screen here
        }


        final Wine wine = args['wine'] as Wine;
        return MaterialPageRoute(
          builder: (_) => WineDetailScreen(wine: wine),
        );

      case booking:
        final args = settings.arguments as Map<String, dynamic>?;
        if (args == null || !args.containsKey('userId')) return _errorRoute();

        final String userId = args['userId'];
        return MaterialPageRoute(
          builder: (_) => BookingScreen(userId: userId),
        );


      case blog:
        return MaterialPageRoute(builder: (_) => const BlogListScreen());

      case categories:
        return MaterialPageRoute(builder: (_) => const CategoryListScreen());

      case categoryWines:
        final args = settings.arguments as Map<String, dynamic>?;
        if (args == null || !args.containsKey('categoryName')) return _errorRoute();
        return MaterialPageRoute(
          builder: (_) =>WineListScreen(categoryName: args['categoryName']),
        );

      case adminDashboard:
        return MaterialPageRoute(builder: (_) => const AdminDashboardScreen());

        case AppRoutes.addOnDetail:
        final args = settings.arguments as Map<String, dynamic>?;
        if (args == null || !args.containsKey('addOn') || args['addOn'] is! AddOn) {
          return _errorRoute();
        }

        return MaterialPageRoute(
          builder: (_) => AddOnDetailScreen(addOn: args['addOn'] as AddOn),
        );

      case AppRoutes.addOnList:
        return MaterialPageRoute(
          builder: (_) => const AddOnListScreen(),
        );
      case userManagement:
        return MaterialPageRoute(builder: (_) => const UserManagementScreen());

      case bookingManagement:
        return MaterialPageRoute(builder: (_) => const BookingManagementScreen());

      case adManagement:
        return MaterialPageRoute(builder: (_) => const AdBannerManagementScreen());

      case search:
        return MaterialPageRoute(builder: (_) => const Placeholder());

      case featuredWines:
        return MaterialPageRoute(
          builder: (_) => WineListScreen(categoryName: 'Featured'),
        );

      case tastingsNearMe:
        return MaterialPageRoute(builder: (_) => const TastingsNearMeScreen());

      case bookSommelier:
        return MaterialPageRoute(builder: (_) => const BookSommelierScreen());


      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(
          title: const Text('Error'),
          backgroundColor: Colors.white,
          elevation: 0,
          foregroundColor: Colors.black87,
        ),
        body: const Center(
          child: Text(
            'Page not found!',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xFF6B7280),
            ),
          ),
        ),
      ),
    );
  }
}
