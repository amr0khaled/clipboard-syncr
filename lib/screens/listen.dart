import 'package:clipboard_syncr/back-ports/listen.dart';
import 'package:clipboard_syncr/back-ports/network.dart';
import 'package:clipboard_syncr/back-ports/pod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ListenUi extends ConsumerStatefulWidget {
  const ListenUi({super.key});

  @override
  ConsumerState<ListenUi> createState() => _ListenUiState();
}

class _ListenUiState extends ConsumerState<ListenUi> {
  PortListener listen = PortListener();

  @override
  Widget build(BuildContext context) {
    String? storedLocalIp = ref.watch(openDevicesPod).currentIpAddress;
    if (storedLocalIp == null) {
      Future<String?> localIp = getLocalIpAddress();
      localIp.then((ip) {
        if (ip != null) {
          ref.read(openDevicesPod).setLocalIp(ip);
        }
      });
    }
    List<String> incomingMessages = ref.watch(openDevicesPod).ipAddresses;
    void Function(List<String>) setIps = ref.read(openDevicesPod).addIps;
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 32),
          child: Text(
            "Listen to incoming discovery message",
            textAlign: TextAlign.left,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          ),
        ),
        const Divider(
          color: Colors.black38,
        ),
        Row(
          children: [
            OutlinedButton(
                onPressed: () {
                  listen.start(setIps);
                },
                child: const Text("Rescan")),
            OutlinedButton(
                onPressed: () {
                  listen.end();
                },
                child: const Text("Stop")),
          ],
        ),
        Expanded(
          child: ListView(
            children:
                incomingMessages.map((e) => ListTile(title: Text(e))).toList(),
          ),
        )
      ],
    );
  }
}
