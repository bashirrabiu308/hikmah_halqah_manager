import 'package:flutter/material.dart';

import '../widgets/dashboard_header.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/dashboard_card.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(AppStrings.dashboard),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.account_circle_outlined),
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const DashboardHeader(userName: "Administrator"),

              const SizedBox(height: 6),

              const SizedBox(height: 35),

              const Row(
                children: [
                  DashboardCard(
                    title: "Teachers",
                    value: "12",
                    icon: Icons.school,
                    color: Colors.blue,
                  ),

                  SizedBox(width: 16),

                  DashboardCard(
                    title: "Students",
                    value: "186",
                    icon: Icons.people,
                    color: Colors.green,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              const Row(
                children: [
                  DashboardCard(
                    title: "Halqahs",
                    value: "8",
                    icon: Icons.menu_book,
                    color: Colors.orange,
                  ),

                  SizedBox(width: 16),

                  DashboardCard(
                    title: "Attendance",
                    value: "95%",
                    icon: Icons.check_circle,
                    color: Colors.purple,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
