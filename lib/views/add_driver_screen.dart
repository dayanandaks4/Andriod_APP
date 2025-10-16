import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/localization_provider.dart';
import '../viewmodels/admin_viewmodel.dart';
import '../models/driver_model.dart';
import '../models/stage_model.dart';

class AddDriverScreen extends StatefulWidget {
  final DriverModel? driver; // Null for add, non-null for edit

  const AddDriverScreen({super.key, this.driver});

  @override
  State<AddDriverScreen> createState() => _AddDriverScreenState();
}

class _AddDriverScreenState extends State<AddDriverScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _whatsappController;
  String? _selectedStage;
  bool _emergencyAvailable = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.driver?.name ?? '');
    _phoneController = TextEditingController(text: widget.driver?.phone ?? '');
    _whatsappController = TextEditingController(text: widget.driver?.whatsappNumber ?? '');
    _selectedStage = widget.driver?.stage;
    _emergencyAvailable = widget.driver?.emergencyAvailable ?? false;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _whatsappController.dispose();
    super.dispose();
  }

  Future<void> _saveDriver() async {
    if (_formKey.currentState!.validate()) {
      if (_selectedStage == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(Provider.of<LocalizationProvider>(context, listen: false)
                .translate('selectStage')),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      final adminViewModel = Provider.of<AdminViewModel>(context, listen: false);
      
      final driver = DriverModel(
        id: widget.driver?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        phone: _phoneController.text,
        whatsappNumber: _whatsappController.text.isEmpty ? null : _whatsappController.text,
        stage: _selectedStage!,
        emergencyAvailable: _emergencyAvailable,
      );

      bool success;
      if (widget.driver == null) {
        success = await adminViewModel.addDriver(driver);
      } else {
        success = await adminViewModel.updateDriver(driver);
      }

      if (success && mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(adminViewModel.successMessage),
            backgroundColor: Colors.green,
          ),
        );
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(adminViewModel.errorMessage),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final localization = Provider.of<LocalizationProvider>(context);
    final adminViewModel = Provider.of<AdminViewModel>(context);
    final isEditing = widget.driver != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing
              ? localization.translate('editDriver')
              : localization.translate('addDriver'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: localization.translate('driverName'),
                  prefixIcon: const Icon(Icons.person),
                  border: const OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return localization.translate('requiredField');
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _phoneController,
                decoration: InputDecoration(
                  labelText: localization.translate('phoneNumber'),
                  prefixIcon: const Icon(Icons.phone),
                  border: const OutlineInputBorder(),
                  hintText: '+91 1234567890',
                ),
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return localization.translate('requiredField');
                  }
                  if (value.length < 10) {
                    return localization.translate('invalidPhone');
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _whatsappController,
                decoration: InputDecoration(
                  labelText: localization.translate('whatsappNumber'),
                  prefixIcon: const Icon(Icons.chat),
                  border: const OutlineInputBorder(),
                  hintText: '+91 1234567890',
                ),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedStage,
                decoration: InputDecoration(
                  labelText: localization.translate('selectStage'),
                  prefixIcon: const Icon(Icons.location_on),
                  border: const OutlineInputBorder(),
                ),
                items: adminViewModel.stages.map((StageModel stage) {
                  return DropdownMenuItem<String>(
                    value: stage.name,
                    child: Text(stage.name),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedStage = value;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return localization.translate('requiredField');
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Card(
                child: SwitchListTile(
                  title: Text(localization.translate('emergencyAvailable')),
                  subtitle: Text('Enable for emergency rides'),
                  secondary: const Icon(Icons.emergency, color: Colors.red),
                  value: _emergencyAvailable,
                  onChanged: (value) {
                    setState(() {
                      _emergencyAvailable = value;
                    });
                  },
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: adminViewModel.isLoading ? null : _saveDriver,
                  child: adminViewModel.isLoading
                      ? const CircularProgressIndicator()
                      : Text(
                          localization.translate('save'),
                          style: const TextStyle(fontSize: 18),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
