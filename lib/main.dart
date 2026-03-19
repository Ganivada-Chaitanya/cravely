import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

import 'providers/cart_provider.dart';
import 'providers/address_provider.dart';

import 'screens/main_home_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/order_success_screen.dart';
import '/address/address_list_screen.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiProvider(

      providers: [

        ChangeNotifierProvider(
          create: (_) => CartProvider(),
        ),

        ChangeNotifierProvider(
          create: (_) => AddressProvider(),
        ),

      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Cravely",

        theme: ThemeData(
          primarySwatch: Colors.orange,
        ),

        initialRoute: "/",

    routes: {

  "/": (context) => const SplashScreen(),

  "/home": (context) => const MainHomeScreen(),

  "/checkout": (context) => const CheckoutScreen(),

  "/payment": (context) => const PaymentScreen(),

  "/orderSuccess": (context) => const OrderSuccessScreen(),

  "/addressList": (context) => const AddressListScreen(),

},
      ),
    );
  }
}