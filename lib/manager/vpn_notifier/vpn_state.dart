enum VpnStatus {
  disconnected,
  connecting,
  connected,
  reconnecting,
  disconnecting,
  waitingConnection,
  authenticating,
  noInternet,
  preparing,
  denied,
  exiting,
  noConnection,
}

class VpnState {
  final bool connected;
  final VpnStatus status;
  final String serverCountry;
  final String serverIp;
  final double downloadSpeed;
  final double uploadSpeed;
  final double progress;
  final String selectedServer;

  const VpnState({
    this.connected = false,
    this.status = VpnStatus.disconnected,
    this.serverCountry = "United States ",
    this.serverIp = "149.40.62.36",
    this.downloadSpeed = 0,
    this.uploadSpeed = 0,
    this.progress = 0,
    this.selectedServer = "United States",
  });

  VpnState copyWith({
    bool? connected,
    VpnStatus? status,
    String? serverCountry,
    String? serverIp,
    double? downloadSpeed,
    double? uploadSpeed,
    double? progress,
    String? selectedServer,
  }) {
    return VpnState(
      connected: connected ?? this.connected,
      status: status ?? this.status,
      serverCountry: serverCountry ?? this.serverCountry,
      serverIp: serverIp ?? this.serverIp,
      downloadSpeed: downloadSpeed ?? this.downloadSpeed,
      uploadSpeed: uploadSpeed ?? this.uploadSpeed,
      progress: progress ?? this.progress,
      selectedServer: selectedServer ?? this.selectedServer,
    );
  }

  String get statusLabel {
    switch (status) {
      case VpnStatus.connected:
        return "Connected";
      case VpnStatus.connecting:
        return "Connecting...";
      case VpnStatus.disconnected:
        return "Disconnected";
      case VpnStatus.disconnecting:
        return "Disconnecting...";
      case VpnStatus.reconnecting:
        return "Reconnecting...";
      case VpnStatus.waitingConnection:
        return "Waiting for connection";
      case VpnStatus.authenticating:
        return "Authenticating...";
      case VpnStatus.noInternet:
        return "No Internet";
      case VpnStatus.preparing:
        return "Preparing...";
      case VpnStatus.denied:
        return "Connection denied";
      case VpnStatus.exiting:
        return "Exiting";
      case VpnStatus.noConnection:
        return "No Connection";
    }
  }
}
