import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OpenDevicesPod extends ChangeNotifier {
  List<String> ipAddresses;
  String? currentIpAddress;
  final int signalingPort = 11001;
  OpenDevicesPod({required this.ipAddresses, required this.currentIpAddress});
  void setLocalIp(String ip) {
    currentIpAddress = ip;
    notifyListeners();
  }

  void addIps(List<String> ips) {
    ips.remove(currentIpAddress);
    ipAddresses = ips;
    notifyListeners();
  }

  void addIp(String ip) {
    ipAddresses.add(ip);
    notifyListeners();
  }

  void removeIpAddress(String ip) {
    ipAddresses.remove(ip);
    notifyListeners();
  }

  void clearIps() {
    ipAddresses = [];
    notifyListeners();
  }
}

final openDevicesPod = ChangeNotifierProvider<OpenDevicesPod>((ref) {
  return OpenDevicesPod(ipAddresses: [], currentIpAddress: null);
});
