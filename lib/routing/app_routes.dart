import 'package:flutter/cupertino.dart';
import 'package:flutter_examen/screens/detail_page.dart';
import 'package:flutter_examen/screens/home_page.dart';
import 'package:flutter_examen/screens/list_page.dart';
import 'package:flutter_examen/screens/splash.dart';
import 'routes.dart';

final Map<String, WidgetBuilder> appRoutes = {
        Routes.splash: (_) => const Splash(),
        Routes.home: (_) => const HomePage(),
        Routes.list: (_) => const ListPage(),
        Routes.detail: (context) {
          final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
          return DetailPage(
            index: args?['index'] ?? 0,
            text: args?['text'] ?? '',
          );
        },
      };