enum VpnEngine {
  lantern,
  foxy,
  tor,
  ether,
}

extension VpnEngineInfo on VpnEngine {
  String get title {
    switch (this) {
      case VpnEngine.lantern:
        return 'Lantern';
      case VpnEngine.foxy:
        return 'Foxy';
      case VpnEngine.tor:
        return 'Tor';
      case VpnEngine.ether:
        return 'Ether';
    }
  }

  String get description {
    switch (this) {
      case VpnEngine.lantern:
        return 'اتصال از طریق سرویس Lantern';
      case VpnEngine.foxy:
        return 'اتصال از طریق سرویس Foxy';
      case VpnEngine.tor:
        return 'اتصال از طریق شبکه Tor';
      case VpnEngine.ether:
        return 'اتصال از طریق موتور Ether';
    }
  }
}
