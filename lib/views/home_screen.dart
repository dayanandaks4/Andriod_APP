import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/localization_provider.dart';
import '../providers/theme_provider.dart';
import '../viewmodels/home_viewmodel.dart';
import '../widgets/driver_card_widget.dart';
import 'emergency_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<HomeViewModel>(context, listen: false).initialize();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localization = Provider.of<LocalizationProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final homeViewModel = Provider.of<HomeViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(localization.translate('appName')),
        actions: [
          // Language Toggle
          IconButton(
            icon: Text(
              localization.isKannada ? 'EN' : 'ಕನ್',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            onPressed: () => localization.toggleLanguage(),
            tooltip: localization.translate('language'),
          ),
          // Theme Toggle
          IconButton(
            icon: Icon(
              themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: () => themeProvider.toggleTheme(),
            tooltip: localization.translate('theme'),
          ),
          // Admin Login
          IconButton(
            icon: const Icon(Icons.admin_panel_settings),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
            tooltip: localization.translate('admin'),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: localization.translate('search'),
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          homeViewModel.searchDrivers('');
                          setState(() {});
                        },
                      )
                    : null,
                border: const OutlineInputBorder(),
              ),
              onChanged: (value) {
                homeViewModel.searchDrivers(value);
                setState(() {});
              },
            ),
          ),
          
          // Stage Filter Chips
          if (homeViewModel.stages.isNotEmpty)
            SizedBox(
              height: 50,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(localization.translate('allStages')),
                      selected: homeViewModel.selectedStage == null,
                      onSelected: (_) => homeViewModel.filterByStage(null),
                    ),
                  ),
                  ...homeViewModel.stages.map((stage) {
                    final stageName = localization.isKannada && stage.nameKannada != null
                        ? stage.nameKannada!
                        : stage.name;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(stageName),
                        selected: homeViewModel.selectedStage == stage.name,
                        onSelected: (_) => homeViewModel.filterByStage(stage.name),
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
          
          // Offline Indicator
          if (homeViewModel.isOffline)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              color: Colors.orange,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.cloud_off, color: Colors.white, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    localization.translate('offlineMessage'),
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
          
          // Drivers List
          Expanded(
            child: homeViewModel.isLoading
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircularProgressIndicator(),
                        const SizedBox(height: 16),
                        Text(localization.translate('loading')),
                      ],
                    ),
                  )
                : homeViewModel.drivers.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search_off,
                              size: 64,
                              color: Colors.grey,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              localization.translate('noDriversFound'),
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: () => homeViewModel.refresh(),
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: homeViewModel.driversByStage.length,
                          itemBuilder: (context, index) {
                            final stage = homeViewModel.driversByStage.keys.elementAt(index);
                            final drivers = homeViewModel.driversByStage[stage]!;
                            
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  child: Text(
                                    '📍 $stage',
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                ...drivers.map((driver) => DriverCardWidget(driver: driver)),
                                const SizedBox(height: 16),
                              ],
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const EmergencyScreen()),
          );
        },
        icon: const Icon(Icons.emergency),
        label: Text(localization.translate('emergencyRide')),
      ),
    );
  }
}
