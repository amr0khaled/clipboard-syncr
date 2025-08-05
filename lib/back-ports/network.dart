import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:network_info_plus/network_info_plus.dart';

Future<String?> getLocalIpAddress() async {
  final info = NetworkInfo();
  final wifiIP = await info.getWifiIP();
  return wifiIP;
}

Future<Timer?> broadcastIp(String localIp, int port) async {
  try {
    // Bind to any address on a random port
    RawDatagramSocket socket =
        await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
    socket.broadcastEnabled = true;

    // Calculate broadcast address (e.g., 192.168.1.255)
    String subnet = localIp.substring(0, localIp.lastIndexOf('.')) + '.255';
    Timer? _timer;

    // Broadcast IP periodically
    Timer.periodic(const Duration(milliseconds: 100), (timer) async {
      _timer = timer;
      socket.send(utf8.encode('IP: $localIp'), InternetAddress(subnet), port);
      print('Broadcasting IP: $localIp to $subnet:$port');
    });
    return _timer;
  } catch (e) {
    print('Error broadcasting IP: $e');
  }
}

Future<List<String>> listenForBroadcasts(int port) async {
  List<String> discoveredIps = [];
  try {
    RawDatagramSocket socket =
        await RawDatagramSocket.bind(InternetAddress.anyIPv4, port);
    print('Listening for broadcasts on port $port');

    socket.listen((event) {
      if (event == RawSocketEvent.read) {
        Datagram? dg = socket.receive();
        if (dg != null) {
          String ip = utf8.decode(dg.data).replaceAll('IP: ', '');
          if (!discoveredIps.contains(ip)) {
            discoveredIps.add(ip);
            print('Discovered IP: $ip');
          }
        }
      }
    });

    // Listen for 10 seconds, then return discovered IPs
    await Future.delayed(const Duration(seconds: 1));
    socket.close();
  } catch (e) {
    print('Error listening for broadcasts: $e');
  }
  return discoveredIps;
}

Future<void> respondToDiscoveredIps(
    List<String> discoveredIps, String localIp, int port) async {
  try {
    // Bind a UDP socket for sending responses
    RawDatagramSocket socket =
        await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
    socket.broadcastEnabled = true;

    // Send a response to each discovered IP
    for (String peerIp in discoveredIps) {
      String response = 'ACK from $localIp';
      socket.send(utf8.encode(response), InternetAddress(peerIp), port);
      print('Sent response to $peerIp: $response');
    }
    socket.close();
  } catch (e) {
    print('Error responding to IPs: $e');
  }
}
