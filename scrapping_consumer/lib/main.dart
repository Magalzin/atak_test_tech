import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scrapping_consumer/core/utils/dependency_injection.dart';
import 'package:scrapping_consumer/features/scrapping/presentation/cubit/scrapping_cubit.dart';
import 'package:scrapping_consumer/features/scrapping/presentation/pages/search_page.dart';

void main() {
  initScrappingInstance();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Scrapping demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
      ),
      home: BlocProvider(create: (_) => getItInstance<ScrappingCubit>(), child: ScrappingSearchPage(),),
    );
  }
}
