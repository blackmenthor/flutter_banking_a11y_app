import 'package:flutter/material.dart';
import 'components/status_bar.dart';
import 'components/greeting_header.dart';
import 'components/app_header.dart';
import 'components/account_card.dart';
import 'components/action_buttons.dart';
import 'components/spotlight_banner.dart';
import 'components/planning_section.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Semantics(
        label: 'Jago banking app main screen',
        child: SafeArea(
          child: Column(
            children: [
              Semantics(
                container: true,
                label: 'App header',
                child: Column(
                  children: [
                    const CustomStatusBar(),
                    const GreetingHeader(
                      userName: 'Moh Reza Akbar Ardiansyah',
                    ),
                    AppHeader(
                      notificationCount: 4,
                      onProfileTap: () {
                        // TODO: Implement profile functionality
                      },
                      onNotificationTap: () {
                        // TODO: Implement notifications functionality
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Semantics(
                  container: true,
                  label: 'Main content',
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        AccountCard(
                          accountName: 'Kantong Utama',
                          accountNumber: '1077 9876 2060',
                          balance: 'Rp0',
                          onToggleBalance: () {
                            // TODO: Implement show/hide balance functionality
                          },
                          onViewActivity: () {
                            // TODO: Implement recent activity functionality
                          },
                        ),
                        const SizedBox(height: 20),
                        ActionButtons(
                          buttons: [
                            ActionButton(
                              icon: Icons.payment,
                              label: 'Transfer & Bayar',
                              description: 'transfer money or pay bills',
                              iconColor: Colors.orange,
                              onTap: () {
                                // TODO: Implement Transfer & Pay functionality
                              },
                            ),
                            ActionButton(
                              icon: Icons.qr_code_scanner,
                              label: 'Scan QRIS',
                              description: 'scan QR code for payments',
                              iconColor: Colors.purple,
                              onTap: () {
                                // TODO: Implement Scan QR functionality
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        SpotlightBanner(
                          imageUrl: 'https://picsum.photos/400/120',
                          offerText: '500RB',
                          description: '500 thousand rupiah bonus offer',
                          onClose: () {
                            // TODO: Implement close banner functionality
                          },
                        ),
                        const SizedBox(height: 20),
                        PlanningSection(
                          onViewAll: () {
                            // TODO: Implement see all functionality
                          },
                          onCreatePlan: () {
                            // TODO: Implement create payment plan functionality
                          },
                          onInviteFriends: () {
                            // TODO: Implement invite friends functionality
                          },
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          // TODO: Implement navigation logic
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey[600],
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
            tooltip: 'Home page',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: 'Kantong',
            tooltip: 'Account pockets',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.swap_horiz),
            label: 'Transaksi',
            tooltip: 'Transaction history',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.credit_card),
            label: 'Kartu',
            tooltip: 'Card management',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz),
            label: 'Lainnya',
            tooltip: 'More options',
          ),
        ],
      ),
    );
  }
}
