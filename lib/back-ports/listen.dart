import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:clipboard_syncr/back-ports/network.dart';
import 'package:network_info_plus/network_info_plus.dart';

class PortListener {
  PortListener({this.interval = const Duration(seconds: 1)});
  final int _listenPort = 11001;
  Duration? interval;
  bool _serverStarted = false;
  late ServerSocket _server;
  late String? _ipAddress;
  List<String> ips = [];

  void _startServer(void Function(List<String>) setIps) async {
    _ipAddress = await getLocalIpAddress();
    _serverStarted = true;
    try {
      if (_ipAddress == null) {
        return;
      }
      print("listener: Ip address: $_ipAddress");
      print("listening");
      List<String> otherIps = await listenForBroadcasts(_listenPort);
      otherIps.remove(_ipAddress);
      ips = otherIps;
      setIps(ips);
      respondToDiscoveredIps(otherIps, _ipAddress!, _listenPort);
    } catch (e) {
      _error("$e");
    }
  }

  void start(void Function(List<String>) setIps) {
    end();
    _startServer(setIps);
  }

  void end() {}

  void _error(String msg) {
    print("Error in listener class: $msg");
  }
}
