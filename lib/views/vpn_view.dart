import 'package:vpn_app/core/app_export.dart';

class VpnView extends ConsumerWidget {
  const VpnView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vpn = ref.watch(vpnNotifierProvider);
    final vpnNotifier = ref.read(vpnNotifierProvider.notifier);
    final vpnServersAsync = ref.watch(storedVpnServersProvider);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.settings, color: AppColors.grey400),
                  ElevatedButton.icon(
                    onPressed: () async {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    icon:
                        Icon(Icons.workspace_premium, color: AppColors.yallow),
                    label: Text(
                      "Premium",
                      style: TextStyle(color: AppColors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              vpn.status.name,
              style: TextStyle(
                color: AppColors.black,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: () async {
                if (vpn.connected) {
                  await vpnNotifier.disconnectVpn();
                } else {
                  await vpnNotifier.connectVpn();
                }
              },
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CircularSeekBar(
                    width: double.infinity,
                    height: 200,
                    progress: vpn.progress,
                    barWidth: 8,
                    startAngle: 45,
                    sweepAngle: 270,
                    trackColor: AppColors.grey400,
                    strokeCap: StrokeCap.butt,
                    progressGradientColors: [
                      AppColors.yallow,
                      AppColors.green,
                      AppColors.yallow
                    ],
                    dashWidth: 1,
                    dashGap: 2,
                    animation: true,
                  ),
                  Container(
                    height: 150,
                    width: 150,
                    decoration: BoxDecoration(
                      color: vpn.connected
                          ? AppColors.green
                          : AppColors.green.withOpacity(0.6),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.power_settings_new,
                      color: AppColors.white,
                      size: 60,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            vpnServersAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
              data: (servers) {
                if (servers.isEmpty) {
                  return const Center(child: Text('No VPN servers available'));
                }

                // Ensure the selected server is valid
                if (!servers.any((s) => s['server'] == vpn.selectedServer)) {
                  vpnNotifier.selectServer(servers.first['server']);
                }

                return Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(horizontal: 32),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.green,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: DropdownButton<String>(
                    underline: const SizedBox(),
                    dropdownColor: AppColors.grey200,
                    value: vpn.selectedServer,
                    iconDisabledColor: AppColors.white,
                    iconEnabledColor: AppColors.white,
                    items: servers.map((server) {
                      final country = server['server'] as String;
                      final flag = server['flag'] ?? '';
                      final ip = server['ip'] ?? '';

                      return DropdownMenuItem<String>(
                        value: country,
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: MediaQuery.of(context).size.width / 3,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(flag, style: const TextStyle(fontSize: 18)),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(country, style: AppStyles.regular16),
                                  Text(ip, style: AppStyles.medium12),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) async {
                      if (value != null) {
                        vpnNotifier.selectServer(value);
                        ref.invalidate(storedVpnServersProvider);
                      }
                    },
                  ),
                );
              },
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Text("${vpn.downloadSpeed.toStringAsFixed(1)} KB",
                          style: AppStyles.regular16),
                      const SizedBox(height: 4),
                      Icon(Icons.arrow_downward, color: AppColors.grey400),
                      Text("Download",
                          style: TextStyle(color: AppColors.green)),
                    ],
                  ),
                  Column(
                    children: [
                      Text("${vpn.uploadSpeed.toStringAsFixed(1)} KB",
                          style: AppStyles.regular16),
                      const SizedBox(height: 4),
                      Icon(Icons.arrow_upward, color: AppColors.grey400),
                      Text("Upload", style: TextStyle(color: AppColors.green)),
                    ],
                  ),
                ],
              ),
            ),
            const Spacer(),
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.green,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.shield, color: Colors.white),
                  const SizedBox(width: 8),
                  Text(
                    vpn.connected
                        ? "Connected to ${vpn.serverCountry}"
                        : "Not Connected",
                    style: AppStyles.regular14,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
