import 'package:clipboard_syncr/back-ports/discovery.dart';
import 'package:clipboard_syncr/back-ports/pod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DiscoveryUi extends ConsumerStatefulWidget {
  const DiscoveryUi({super.key});

  @override
  ConsumerState<DiscoveryUi> createState() => _DiscoveryUiState();
}

class _DiscoveryUiState extends ConsumerState<DiscoveryUi> {
  List<String> discoveredDevices = [];
  void addIps(ips) {
    setState(() => discoveredDevices);
  }

  late Discovery discovery;
  @override
  void initState() {
    super.initState();
    discovery = Discovery();
  }

  @override
  Widget build(BuildContext context) {
    void Function(List<String>) setIps = ref.read(openDevicesPod).addIps;
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 32),
          child: Text(
            "Discover devices",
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
                onPressed: () async {
                  print("pressed");
                  await discovery.start(setIps);
                },
                child: const Text("Rescan")),
            OutlinedButton(
                onPressed: () {
                  print("end");
                  discovery.end();
                },
                child: const Text("Stop"))
          ],
        ),
        Expanded(
          child: ListView(
            children: List.generate(discoveredDevices.length, (i) {
              return ListTile(title: Text(discoveredDevices[i]));
            }),
          ),
        )
      ],
    );
  }
}
