// lib/main.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/repositories/voucher_repository.dart';
import 'logic/cubit/voucher_cubit.dart';
import 'ui/screens/voucher_screen.dart';

void main() {
  runApp(const VoucherApp());
}

class VoucherApp extends StatelessWidget {
  const VoucherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Voucher App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6C3CE1)),
        useMaterial3: true,
        fontFamily: 'sans-serif',
      ),
      home: BlocProvider(
        create: (_) => VoucherCubit(VoucherRepository()),
        child: const VoucherScreen(),
      ),
    );
  }
}
