import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/vpn_engine.dart';
import '../providers/vpn_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<VpnProvider>(
      builder: (context, vpn, child) {
        final connected = vpn.status == VpnStatus.connected;

        return Scaffold(
          backgroundColor: const Color(0xFF080D18),
          appBar: AppBar(
            backgroundColor: const Color(0xFF080D18),
            title: const Text(
              'MobVpn',
              style: TextStyle(
                color: Color(0xFF42B7FF),
                fontWeight: FontWeight.bold,
                fontSize: 25,
              ),
            ),
            centerTitle: true,
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(22),
              child: Column(
                children: [
                  const SizedBox(height: 25),
                  const Icon(
                    Icons.shield_rounded,
                    size: 100,
                    color: Color(0xFF168BFF),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'اتصال امن با MobVpn',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: const Color(0xFF111C30),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: const Color(0xFF168BFF),
                      ),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'وضعیت اتصال',
                          style: TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          vpn.status.title,
                          style: TextStyle(
                            color: connected
                                ? Colors.greenAccent
                                : Colors.orangeAccent,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  const Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'انتخاب موتور اتصال',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...VpnEngine.values.map((engine) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF111C30),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: vpn.selectedEngine == engine
                              ? const Color(0xFF168BFF)
