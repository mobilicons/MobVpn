import 'package:flutter/material.dart';

import '../models/vpn_server.dart';

class ServersScreen extends StatelessWidget {
  const ServersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const List<VpnServer> servers = [];

    return Scaffold(
      backgroundColor: const Color(0xFF080D18),
      appBar: AppBar(
        title: const Text('انتخاب سرور'),
        backgroundColor: const Color(0xFF080D18),
      ),
      body: servers.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.dns_rounded,
                      size: 75,
                      color: Color(0xFF168BFF),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'هنوز سروری اضافه نشده است',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'پس از راه‌اندازی منابع اتصال، '
                      'سرورهای قابل استفاده اینجا نمایش داده می‌شوند.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white60,
                        height: 1.7,
                      ),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              itemCount: servers.length,
              itemBuilder: (context, index) {
                final server = servers[index];

                return ListTile(
                  leading: const Icon(
                    Icons.public,
                    color: Color(0xFF42B7FF),
                  ),
                  title: Text(server.name),
                  subtitle: Text(server.country),
                  trailing: Text('${server.ping} ms'),
                );
              },
            ),
    );
  }
}
