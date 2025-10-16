import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/localization_provider.dart';
import '../viewmodels/admin_viewmodel.dart';
import '../viewmodels/auth_viewmodel.dart';
import 'add_driver_screen.dart';
import 'add_stage_screen.dart';
import '../widgets/driver_card_widget.dart';
import 'home_screen.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AdminViewModel>(context, listen: false).initialize();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localization = Provider.of<LocalizationProvider>(context);
    final adminViewModel = Provider.of<AdminViewModel>(context);
    final authViewModel = Provider.of<AuthViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(localization.translate('adminDashboard')),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              authViewModel.logout();
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const HomeScreen()),
              );
            },
            tooltip: localization.translate('logout'),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: localization.translate('manageDrivers')),
            Tab(text: localization.translate('manageStages')),
            Tab(text: localization.translate('emergencyManagement')),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Manage Drivers Tab
          _buildDriversTab(context, adminViewModel, localization),
          // Manage Stages Tab
          _buildStagesTab(context, adminViewModel, localization),
          // Emergency Management Tab
          _buildEmergencyTab(context, adminViewModel, localization),
        ],
      ),
      floatingActionButton: _tabController.index == 2
          ? null
          : FloatingActionButton.extended(
              onPressed: () {
                if (_tabController.index == 0) {
                  // Add Driver
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const AddDriverScreen()),
                  );
                } else if (_tabController.index == 1) {
                  // Add Stage
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const AddStageScreen()),
                  );
                }
              },
              icon: const Icon(Icons.add),
              label: Text(
                _tabController.index == 0
                    ? localization.translate('addDriver')
                    : localization.translate('addStage'),
              ),
            ),
    );
  }

  Widget _buildDriversTab(BuildContext context, AdminViewModel viewModel, LocalizationProvider localization) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Icon(Icons.people, size: 32, color: Theme.of(context).colorScheme.primary),
                        const SizedBox(height: 8),
                        Text(
                          '${viewModel.drivers.length}',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        Text(localization.translate('totalDrivers')),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Icon(Icons.emergency, size: 32, color: Colors.red),
                        const SizedBox(height: 8),
                        Text(
                          '${viewModel.emergencyDrivers.length}',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        Text(localization.translate('emergencyDrivers')),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: viewModel.drivers.isEmpty
              ? Center(
                  child: Text(localization.translate('noDriversAvailable')),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: viewModel.drivers.length,
                  itemBuilder: (context, index) {
                    final driver = viewModel.drivers[index];
                    return DriverCardWidget(
                      driver: driver,
                      isAdmin: true,
                      onEdit: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => AddDriverScreen(driver: driver),
                          ),
                        );
                      },
                      onDelete: () async {
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text(localization.translate('confirmDelete')),
                            content: Text('${localization.translate('deleteDriver')}: ${driver.name}?'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context, false),
                                child: Text(localization.translate('cancel')),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(context, true),
                                child: Text(localization.translate('delete')),
                              ),
                            ],
                          ),
                        );
                        
                        if (confirm == true && context.mounted) {
                          await viewModel.deleteDriver(driver.id, driver.stage);
                        }
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildStagesTab(BuildContext context, AdminViewModel viewModel, LocalizationProvider localization) {
    return Column(
      children: [
        Expanded(
          child: viewModel.stages.isEmpty
              ? Center(
                  child: Text(localization.translate('noDriversAvailable')),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: viewModel.stages.length,
                  itemBuilder: (context, index) {
                    final stage = viewModel.stages[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: const Icon(Icons.location_on),
                        title: Text(stage.name),
                        subtitle: stage.nameKannada != null
                            ? Text(stage.nameKannada!)
                            : null,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Chip(
                              label: Text('${stage.driverCount}'),
                              avatar: const Icon(Icons.people, size: 16),
                            ),
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => AddStageScreen(stage: stage),
                                  ),
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                final confirm = await showDialog<bool>(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: Text(localization.translate('confirmDelete')),
                                    content: Text('${localization.translate('deleteStage')}: ${stage.name}?'),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context, false),
                                        child: Text(localization.translate('cancel')),
                                      ),
                                      TextButton(
                                        onPressed: () => Navigator.pop(context, true),
                                        child: Text(localization.translate('delete')),
                                      ),
                                    ],
                                  ),
                                );
                                
                                if (confirm == true && context.mounted) {
                                  await viewModel.deleteStage(stage.id);
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildEmergencyTab(BuildContext context, AdminViewModel viewModel, LocalizationProvider localization) {
    return viewModel.emergencyDrivers.isEmpty
        ? Center(
            child: Text(localization.translate('noEmergencyDrivers')),
          )
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: viewModel.emergencyDrivers.length,
            itemBuilder: (context, index) {
              final driver = viewModel.emergencyDrivers[index];
              return DriverCardWidget(
                driver: driver,
                isEmergency: true,
              );
            },
          );
  }
}
