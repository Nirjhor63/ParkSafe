import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get_storage/get_storage.dart';
import 'package:parksafe/data/repositories.authentication/authentication_repository.dart';
import 'package:parksafe/screens/login/login.dart';
import 'package:parksafe/screens/login/verify_email.dart';
import 'screens/home_screen.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'firebase_options.dart';

void main() async {
  final WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();

  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform).then((FirebaseApp value) => Get.put(AuthenticationRepository()),);

  runApp(const ParkSafeApp());
}


class ParkSafeApp extends StatelessWidget {
  const ParkSafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ParkSafe',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const Scaffold(backgroundColor: Color.fromARGB(255, 54, 244, 181), body: Center(child: CircularProgressIndicator(color: Colors.black,),),),
    );
  }
}
