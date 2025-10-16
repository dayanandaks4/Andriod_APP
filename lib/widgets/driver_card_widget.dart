import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/driver_model.dart';
import '../providers/localization_provider.dart';
import '../viewmodels/admin_viewmodel.dart';

class DriverCardWidget extends StatelessWidget {
  final DriverModel driver;
  final bool isEmergency;
  final bool isAdmin;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const DriverCardWidget({
    super.key,
    required this.driver,
    this.isEmergency = false,
    this.isAdmin = false,
    this.onEdit,
    this.onDelete,
  });

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    }
  }

  Future<void> _openWhatsApp(String phoneNumber) async {
    final Uri whatsappUri = Uri.parse('https://wa.me/${phoneNumber.replaceAll(RegExp(r'[^\d+]'), '')}');
    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final localization = Provider.of<LocalizationProvider>(context);
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: isEmergency ? 4 : 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isEmergency
            ? BorderSide(color: Colors.red, width: 2)
            : BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: isEmergency
                      ? Colors.red[100]
                      : Theme.of(context).colorScheme.primaryContainer,
                  child: Icon(
                    Icons.person,
                    size: 32,
                    color: isEmergency
                        ? Colors.red
                        : Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        driver.name,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            size: 16,
                            color: Colors.grey[600],
                          ),
                          const SizedBox(width: 4),
                          Text(
                            driver.stage,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (driver.emergencyAvailable)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.emergency, color: Colors.white, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          localization.translate('emergency'),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Phone Number
            Row(
              children: [
                Icon(Icons.phone, size: 18, color: Colors.grey[700]),
                const SizedBox(width: 8),
                Text(
                  driver.phone,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
            
            if (driver.whatsappNumber != null) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.chat, size: 18, color: Colors.green[700]),
                  const SizedBox(width: 8),
                  Text(
                    driver.whatsappNumber!,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ],
            
            const SizedBox(height: 16),
            
            // Action Buttons
            if (!isAdmin)
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _makePhoneCall(driver.phone),
                      icon: const Icon(Icons.phone),
                      label: Text(localization.translate('callNow')),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  if (driver.whatsappNumber != null) ...[
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _openWhatsApp(driver.whatsappNumber!),
                        icon: const Icon(Icons.chat),
                        label: Text(localization.translate('whatsapp')),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green[700],
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ],
                ],
              )
            else
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: onEdit,
                      icon: const Icon(Icons.edit),
                      label: Text(localization.translate('edit')),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: onDelete,
                      icon: const Icon(Icons.delete),
                      label: Text(localization.translate('delete')),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton(
                    icon: Icon(
                      driver.emergencyAvailable ? Icons.emergency : Icons.emergency_outlined,
                      color: driver.emergencyAvailable ? Colors.red : Colors.grey,
                    ),
                    onPressed: () {
                      final adminViewModel = Provider.of<AdminViewModel>(context, listen: false);
                      adminViewModel.toggleEmergencyAvailability(
                        driver.id,
                        !driver.emergencyAvailable,
                      );
                    },
                    tooltip: 'Toggle Emergency',
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
