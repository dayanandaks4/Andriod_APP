import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/localization_provider.dart';
import '../viewmodels/admin_viewmodel.dart';
import '../models/stage_model.dart';

class AddStageScreen extends StatefulWidget {
  final StageModel? stage; // Null for add, non-null for edit

  const AddStageScreen({super.key, this.stage});

  @override
  State<AddStageScreen> createState() => _AddStageScreenState();
}

class _AddStageScreenState extends State<AddStageScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _nameKannadaController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.stage?.name ?? '');
    _nameKannadaController = TextEditingController(text: widget.stage?.nameKannada ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nameKannadaController.dispose();
    super.dispose();
  }

  Future<void> _saveStage() async {
    if (_formKey.currentState!.validate()) {
      final adminViewModel = Provider.of<AdminViewModel>(context, listen: false);
      
      final stage = StageModel(
        id: widget.stage?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        nameKannada: _nameKannadaController.text.isEmpty ? null : _nameKannadaController.text,
        driverCount: widget.stage?.driverCount ?? 0,
      );

      bool success;
      if (widget.stage == null) {
        success = await adminViewModel.addStage(stage);
      } else {
        success = await adminViewModel.updateStage(stage);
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
    final isEditing = widget.stage != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing
              ? localization.translate('editStage')
              : localization.translate('addStage'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Stage Information',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Add a new stage (village area) where auto drivers operate.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: localization.translate('stageName'),
                  prefixIcon: const Icon(Icons.location_on),
                  border: const OutlineInputBorder(),
                  hintText: 'e.g., Main Market',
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
                controller: _nameKannadaController,
                decoration: InputDecoration(
                  labelText: localization.translate('stageNameKannada'),
                  prefixIcon: const Icon(Icons.language),
                  border: const OutlineInputBorder(),
                  hintText: 'e.g., ಮುಖ್ಯ ಮಾರುಕಟ್ಟೆ',
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: adminViewModel.isLoading ? null : _saveStage,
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
