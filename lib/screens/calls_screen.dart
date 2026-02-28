import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../models/call_model.dart';
import '../utils/permission_handler.dart';
import '../widgets/permission_dialog.dart';

class CallsScreen extends StatelessWidget {
  const CallsScreen({super.key});

  Future<void> _handleCall(BuildContext context, bool isVideo) async {
    final micGranted = await PermissionService.isPermissionGranted(Permission.microphone);
    final cameraGranted = isVideo 
        ? await PermissionService.isPermissionGranted(Permission.camera)
        : true;

    if (!micGranted || !cameraGranted) {
      if (context.mounted) {
        showDialog(
          context: context,
          builder: (context) => PermissionDialog(
            title: isVideo ? 'Camera & Microphone Permission' : 'Microphone Permission',
            message: isVideo
                ? 'WhatsApp needs access to camera and microphone for video calls.'
                : 'WhatsApp needs access to microphone for voice calls.',
            onGranted: () async {
              final permissions = isVideo
                  ? [Permission.camera, Permission.microphone]
                  : [Permission.microphone];

              final results = await permissions.request();
              final allGranted = results.values.every((status) => status.isGranted);

              if (allGranted && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(isVideo ? 'Starting video call...' : 'Starting voice call...'),
                  ),
                );
              } else if (context.mounted) {
                PermissionDialog.showPermissionDeniedDialog(
                  context,
                  isVideo ? 'Camera and Microphone' : 'Microphone',
                );
              }
            },
          ),
        );
      }
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(isVideo ? 'Starting video call...' : 'Starting voice call...'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: callData.length,
      itemBuilder: (context, index) {
        final call = callData[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.grey,
            child: Text(
              call.name[0],
              style: const TextStyle(color: Colors.white),
            ),
          ),
          title: Text(
            call.name,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Row(
            children: [
              Icon(
                call.isIncoming ? Icons.call_received : Icons.call_made,
                size: 16,
                color: call.isIncoming ? Colors.red : Colors.green,
              ),
              const SizedBox(width: 4),
              Text(call.time),
            ],
          ),
          trailing: IconButton(
            icon: Icon(
              call.isVideo ? Icons.videocam : Icons.call,
              color: const Color(0xFF075E54),
            ),
            onPressed: () => _handleCall(context, call.isVideo),
          ),
        );
      },
    );
  }
}
