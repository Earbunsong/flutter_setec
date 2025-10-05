import 'package:fh_1/views/main_page/main_page.dart';
import 'package:fh_1/views/splash_page/splash_page.dart';
import 'package:fh_1/views/product_detail/product_page.dart';

final route = {
  SplashPage.routeName: (context) => const SplashPage(),
  MainPage.routeName: (context) => const MainPage(),
  ProductDetailPage.routeName: (context) => const ProductDetailPage(),
};
