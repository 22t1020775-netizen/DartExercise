import 'package:flutter/material.dart';

// Mainpage
import 'screens/mainpage_screen.dart';

// Bài 1 - 3
import 'screens/bai1_classroom_screen.dart';
import 'screens/bai3_color_timer_screen.dart';
import 'screens/color_changer_screen.dart';
import 'screens/counter_screen.dart';
import 'screens/timer_countdown_screen.dart';

// Bài 2 - Hotel List
import 'screens/bai2_hotel_list_file_screen.dart';

// Bài 4
import 'screens/bai4_auth_menu_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/profile_screen.dart';

// Bài 5
import 'screens/bai5_product_screen.dart';
//import 'screens/product_detail_screen.dart'; // nếu có

// Bài 6 - Travel Detail Screen (mới thêm)
import 'screens/bai6_travel_detail_screen.dart'; // Đã thêm import
//Bai 7
import 'screens/bai7_fakestore_api_screen.dart';
//Bài 8
import 'screens/bai8_my_home_page.dart';

//Bài 9
import 'screens/bai9_auth_api_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Dart',
      debugShowCheckedModeBanner: false,

      initialRoute: '/mainpage',

      routes: {
        '/mainpage': (context) => const MainPageScreen(),

        // Bài 1 - 3
        '/bai1': (context) => const Bai1ClassroomScreen(),
        '/bai3': (context) => const Bai3ColorTimerScreen(),
        '/color': (context) => const ColorChangerScreen(),
        '/counter': (context) => const CounterScreen(),
        '/timer': (context) => const TimerCountdownScreen(),

        // Bài 2
        '/hotel_list_file': (context) => const Bai2HotelListFileScreen(),

        // Bài 4
        '/auth': (context) => const Bai4AuthMenuScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/profile': (context) =>
            const ProfileScreen(email: 'demo@example.com'),

        // Bài 5
        '/products': (context) => const Bai5ProductScreen(),

        // Bài 6 - Mới thêm
        '/bai6': (context) => const Bai6TravelDetailScreen(),
        // hoặc nếu bạn muốn tên route đẹp hơn:
        // '/travel_detail': (context) => const Bai6TravelDetailScreen(),
        // Bài 6 - Fake Store API
        '/bai7': (context) => const Bai7FakeStoreScreen(),
        //Bài 8
        '/bai8': (context) => const Bai8MyHomePage(),

        //Bài 9
        '/bai9': (context) => const Bai9AuthApiScreen(),

      },

      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (_) => const MainPageScreen(),
        );
      },
    );
  }
}