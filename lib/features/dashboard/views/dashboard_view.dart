import 'package:flutter/material.dart';
import 'package:mvvm_arc/core/constants/app_sizes.dart';
import 'package:mvvm_arc/core/utils/responsive.dart';
import 'package:mvvm_arc/core/utils/widgets/responsive_layout.dart';
import 'package:mvvm_arc/features/dashboard/widgets/dashboard_content.dart';
import 'package:mvvm_arc/features/dashboard/widgets/dashboard_sidebar.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Store Dashboard"),
        actions: [
          if (!isDesktop)
            Builder(
              builder: (context) {
                return IconButton(
                  onPressed: () {
                    Scaffold.of(context).openEndDrawer();
                  },
                  icon: Icon(Icons.menu),
                );
              },
            ),
        ],
      ),
      endDrawer: isDesktop ? null
      :Drawer(
        child: DashboardSidebar(),
      ),
      body: ResponsiveLayout(
        mobile: DashboardContent(columns: 2, padding: AppSizes.md), 
        tablet: DashboardContent(columns: 2, padding: AppSizes.lg), 
        desktop: Row(
          children: [
            DashboardSidebar(),
            VerticalDivider(),
            Expanded(child: DashboardContent(columns: 4, padding: AppSizes.xl))
          ],
        )),
    );
  }
}
