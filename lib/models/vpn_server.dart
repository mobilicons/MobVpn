class VpnServer {
  final String id;
  final String name;
  final String country;
  final String countryCode;
  final String host;
  final int port;
  final int ping;
  final bool isAvailable;

  const VpnServer({
    required this.id,
    required this.name,
    required this.country,
    required this.countryCode,
    required this.host,
    required this.port,
    this.ping = 0,
    this.isAvailable = false,
  });
}
