import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:clipboard_syncr/back-ports/network.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:network_info_plus/network_info_plus.dart';

class Discovery {
  Discovery({this.interval = const Duration(seconds: 1)});
  Duration? interval;
  final int _discoveryPort = 11001;
  bool _discoverStarted = false;
  final List<String> _ipsToScan = [];
  late String? _ipAddress;
  List<String> ips = [];
  Timer? timer;

  Future<void> _startDiscover(void Function(List<String>) setIps) async {
    bool _discoverStarted = true;
    _ipAddress = await getLocalIpAddress();
    print("discover: ip address: $_ipAddress");
    if (_ipAddress != null) {
      print("discover: broadcasting");
      timer = await broadcastIp(_ipAddress!, _discoveryPort);
      List<String> otherIps = await listenForBroadcasts(_discoveryPort);
      print("discover: discovered ips: $otherIps");
      otherIps.remove(_ipAddress);
      ips = otherIps;
      setIps(ips);
    }
  }

  Future<void> start(void Function(List<String>) setIps) async {
    end();
    print("Start discover");
    print("ips $_ipsToScan");
    await _startDiscover(setIps);
    // Timer.periodic(interval!, _startPeriodic);
  }

  void end() {
    if (timer != null) {
      timer?.cancel();
    }
    _discoverStarted = false;
  }

  void _error(String msg) {
    print("Error in discovery class: $msg");
  }
}
