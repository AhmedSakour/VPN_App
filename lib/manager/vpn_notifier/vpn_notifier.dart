import 'dart:async';
import 'dart:developer';

import 'package:vpn_app/core/app_export.dart';

final vpnNotifierProvider =
    StateNotifierProvider.autoDispose<VpnNotifier, VpnState>(
  (ref) => VpnNotifier(const VpnState()),
);
final storedVpnServersProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
  return await VpnNotifier.getStoredVpnServers();
});

class VpnNotifier extends StateNotifier<VpnState> {
  VpnNotifier(super.state) {
    _init();
  }
  static final supabase = Supabase.instance.client;
  static const FlutterSecureStorage secureStorage = FlutterSecureStorage();
  static const String storageKey = 'vpn_servers';

  final wireguard = WireGuardFlutter.instance;
  StreamSubscription<VpnStage>? _stageSub;
  static const platform = MethodChannel('com.example.vpn_app/vpn');
  Timer? _speedTimer;
  Timer? _probeTimer;

  final Duration probeInterval = const Duration(seconds: 3);
  final Duration socketTimeout = const Duration(seconds: 2);
  final String fallbackProbeHost = '1.1.1.1';
  final int fallbackProbePort = 53;

  Future<void> _init() async {
    await _initWireGuard();
  }

  Future<void> _initWireGuard() async {
    await wireguard.initialize(interfaceName: 'wg0');
    _stageSub = wireguard.vpnStageSnapshot.listen((stage) {
      log('WireGuard stage: ${stage.name}');
      VpnStatus vpnStatus;
      switch (stage) {
        case VpnStage.connected:
          vpnStatus = VpnStatus.connected;
          break;
        case VpnStage.connecting:
          vpnStatus = VpnStatus.connecting;
          break;
        case VpnStage.disconnected:
          vpnStatus = VpnStatus.disconnected;
          break;
        case VpnStage.disconnecting:
          vpnStatus = VpnStatus.disconnecting;
          break;
        case VpnStage.waitingConnection:
          vpnStatus = VpnStatus.waitingConnection;
          break;
        case VpnStage.reconnect:
          vpnStatus = VpnStatus.reconnecting;
          break;
        default:
          vpnStatus = VpnStatus.noConnection;
      }

      if (state.status != VpnStatus.noInternet) {
        state = state.copyWith(
          status: vpnStatus,
          connected: vpnStatus == VpnStatus.connected,
        );
      }
    });
  }

  static Future<Map<String, int>> getTrafficStats() async {
    final result = await platform.invokeMethod<Map>('getTrafficStats');
    return {
      "rxBytes": result?['rxBytes'] ?? 0,
      "txBytes": result?['txBytes'] ?? 0,
    };
  }

  Future<bool> _udpProbeToServer(String host, int port) async {
    try {
      final addr = InternetAddress(host);
      final RawDatagramSocket socket =
          await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0)
              .timeout(socketTimeout);
      try {
        socket.send(Uint8List.fromList([0]), addr, port);
      } finally {
        socket.close();
      }
      return true;
    } on SocketException catch (e) {
      log('UDP probe socket exception: $e');
      return false;
    } on TimeoutException catch (e) {
      log('UDP probe timeout: $e');
      return false;
    } catch (e) {
      log('UDP probe error: $e');
      return false;
    }
  }

  Future<bool> _tcpProbe(String host, int port) async {
    try {
      final Socket sock =
          await Socket.connect(host, port, timeout: socketTimeout);
      sock.destroy();
      return true;
    } on SocketException catch (e) {
      log('TCP probe socket exception: $e');
      return false;
    } on TimeoutException catch (e) {
      log('TCP probe timeout: $e');
      return false;
    } catch (e) {
      log('TCP probe error: $e');
      return false;
    }
  }

  void _startProbeTimer() {
    _probeTimer?.cancel();
    _probeTimer = Timer.periodic(probeInterval, (_) async {
      final generalOk = await _tcpProbe(fallbackProbeHost, fallbackProbePort);

      bool serverOk = true;
      final serverIp = state.serverIp;
      if (serverIp.isNotEmpty) {
        serverOk = await _udpProbeToServer(serverIp, 51820);
      }

      if (!generalOk) {
        if (state.status != VpnStatus.noInternet) {
          log('Probe result: NO INTERNET');
          state =
              state.copyWith(status: VpnStatus.noInternet, connected: false);
        }
      } else {
        if (!serverOk) {
          if (state.status != VpnStatus.reconnecting) {
            log('Probe result: Internet OK, server unreachable -> reconnecting');
            state = state.copyWith(
                status: VpnStatus.reconnecting, connected: false);
          }
        } else {
          if (state.status == VpnStatus.noInternet ||
              state.status == VpnStatus.reconnecting ||
              state.status == VpnStatus.waitingConnection) {
            log('Probe result: Internet & server reachable -> CONNECTED');
            state =
                state.copyWith(status: VpnStatus.connected, connected: true);
          }
        }
      }
    });
  }

  Future<void> connectVpn() async {
    _startProbeTimer();
    await _loadingVpn();
    final data = await getStoredVpnServers();

    for (var element in data) {
      if (element['server'] == state.selectedServer) {
        await wireguard.startVpn(
          wgQuickConfig: element['config'],
          serverAddress: "${element['ip']}:51820",
          providerBundleIdentifier: "com.example.vpn_app",
        );
        state = state.copyWith(
          serverCountry: state.selectedServer,
          serverIp: element['ip'],
        );
      }
    }

    _startSpeedMonitor();
  }

  Future<void> disconnectVpn() async {
    await wireguard.stopVpn();
    state = state.copyWith(
      connected: false,
      downloadSpeed: 0,
      uploadSpeed: 0,
      progress: 0,
      status: VpnStatus.disconnected,
    );
    _speedTimer?.cancel();
  }

  void _startSpeedMonitor() {
    _speedTimer?.cancel();
    int prevRx = 0;
    int prevTx = 0;

    _speedTimer = Timer.periodic(const Duration(seconds: 1), (_) async {
      final stats = await getTrafficStats();
      final rx = stats['rxBytes']!;
      final tx = stats['txBytes']!;

      if (prevRx != 0 && prevTx != 0) {
        final rxDiff = rx - prevRx;
        final txDiff = tx - prevTx;

        state = state.copyWith(
          downloadSpeed: rxDiff / 1024,
          uploadSpeed: txDiff / 1024,
        );
      }

      prevRx = rx;
      prevTx = tx;
    });
  }

  Future<void> _loadingVpn() async {
    state = state.copyWith(progress: 0);
    for (var i = 0; i <= 6; i++) {
      await Future.delayed(const Duration(seconds: 1));
      state = state.copyWith(
          progress: state.progress + 15, status: VpnStatus.connecting);
    }
  }

  Future<void> selectServer(String server) async {
    final wasConnected = state.connected;

    state = state.copyWith(
      progress: 0,
      selectedServer: server,
      connected: wasConnected ? false : state.connected,
    );

    if (wasConnected) {
      await disconnectVpn();
      await connectVpn();
    }
  }

  static Future<void> fetchAndStoreVpnServers() async {
    try {
      final response = await supabase.from('VPN_SERVERS').select();

      if (response.isEmpty) {
        log('No VPN servers found.');
        return;
      }

      final vpnDataJson = jsonEncode(response);
      await secureStorage.write(key: storageKey, value: vpnDataJson);

      log('VPN servers fetched and stored securely.');
    } on PostgrestException catch (e) {
      log('Supabase database error: ${e.message}');
    } on AuthException catch (e) {
      log('Authentication error: ${e.message}');
    } on FormatException catch (e) {
      log(' Data formatting error: ${e.message}');
    } on Exception catch (e) {
      log(' Unknown error occurred: $e');
    }
  }

  static Future<List<Map<String, dynamic>>> getStoredVpnServers() async {
    try {
      final jsonString = await secureStorage.read(key: storageKey);
      if (jsonString == null) {
        log(' No VPN data found in secure storage.');
        return [];
      }

      final List<dynamic> decoded = jsonDecode(jsonString);
      return List<Map<String, dynamic>>.from(decoded);
    } on FormatException catch (e) {
      log('JSON parsing error: ${e.message}');
      return [];
    } on Exception catch (e) {
      log('Failed to read from secure storage: $e');
      return [];
    }
  }

  @override
  void dispose() {
    _stageSub?.cancel();

    _speedTimer?.cancel();
    _probeTimer?.cancel();
    super.dispose();
  }
}
