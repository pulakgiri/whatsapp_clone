import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../models/status_model.dart';
import '../utils/permission_handler.dart';
import '../widgets/permission_dialog.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  Future<void> _handleAddStatus(BuildContext context) async {
    final cameraGranted = await PermissionService.isPermissionGranted(Permission.camera);
    final storageGranted = await PermissionService.isPermissionGranted(Permission.photos);

    if (!cameraGranted || !storageGranted) {
      if (context.mounted) {
        showDialog(
          context: context,
          builder: (context) => PermissionDialog(
            title: 'Camera & Storage Permission',
            message: 'WhatsApp needs access to camera and storage to add status.',
            onGranted: () async {
              final results = await [
                Permission.camera,
                Permission.photos,
              ].request();

              final allGranted = results.values.every((status) => status.isGranted);

              if (allGranted && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Opening camera...')),
                );
              } else if (context.mounted) {
                PermissionDialog.showPermissionDeniedDialog(
                  context,
                  'Camera and Storage',
                );
              }
            },
          ),
        );
      }
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Opening camera...')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ListTile(
          leading: Stack(
            children: [
              const CircleAvatar(
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, color: Colors.white),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Color(0xFF25D366),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, size: 16, color: Colors.white),
                ),
              ),
            ],
          ),
          title: const Text(
            'My status',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: const Text('Tap to add status update'),
          onTap: () => _handleAddStatus(context),
        ),
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Recent updates',
            style: TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ...statusData.map((status) => ListTile(
          leading: Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFF25D366),
                width: 2,
              ),
            ),
            child: CircleAvatar(
              backgroundColor: Colors.grey,
              child: Text(
                status.name[0],
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
          title: Text(
            status.name,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(status.time),
        )),
      ],
    );
  }
}
