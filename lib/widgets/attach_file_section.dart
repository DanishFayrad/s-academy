import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/file_provider.dart';

class AttachFileSection extends StatelessWidget {
  const AttachFileSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF111214),
      child: Consumer<FileProvider>(
        builder: (context, fileProvider, child) {
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 12),
            itemCount: fileProvider.files.length,
            itemBuilder: (context, index) {
              return _buildFileCard(
                context,
                fileProvider.files[index],
                fileProvider,
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildFileCard(BuildContext context, dynamic file, FileProvider provider) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF393C43),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Image.asset(
            'assets/images/file.png',
            width: 40,
            height: 40,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.insert_drive_file,
                color: Colors.white,
                size: 40,
              );
            },
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  file.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    letterSpacing: 0.05,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  file.size,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              provider.downloadFile(file, context);
            },
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFF4AC1D),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.download,
                color: Colors.white,
                size: 19,
              ),
            ),
          ),
        ],
      ),
    );
  }
}