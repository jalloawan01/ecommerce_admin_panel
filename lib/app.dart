import 'package:ecommerce_admin_panel/src/pages/admin/audit/audit_page.dart';
import 'package:ecommerce_admin_panel/src/state/admin/notification_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Pages..
import 'src/pages/admin/admin_shell.dart';
import 'src/pages/admin/categories/categories_page.dart';
import 'src/pages/admin/inventory/inventory_page.dart';
import 'src/pages/admin/orders/orders_page.dart';
import 'src/pages/admin/products/product_list_page.dart';
import 'src/pages/admin/settings/settings_page.dart';
import 'src/pages/auth/auth_gate.dart';
import 'src/pages/auth/login_page.dart';

// State management.
import 'src/state/admin/audit_controller.dart';
import 'src/state/admin/category_controller.dart';
import 'src/state/admin/inventory_controller.dart';
import 'src/state/admin/order_controller.dart';
import 'src/state/admin/product_controller.dart';
import 'src/state/auth_controller.dart';

// Theme..
import 'src/theme/theme.dart';
import 'src/theme/theme_controller.dart';

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeController()),
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => ProductController()),
        ChangeNotifierProvider(create: (_) => CategoryController()),
        ChangeNotifierProvider(create: (_) => InventoryController()),
        ChangeNotifierProvider(create: (_) => OrderController()),
        ChangeNotifierProvider(create: (_) => AuditController()),
        ChangeNotifierProvider(create: (_) => NotificationController()),
      ],
      child: Consumer<ThemeController>(
        builder: (context, themeController, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Ecommerce Admin Panel',
            
            // Theme.. wiring.
            // Connect AppTheme to the widget tree.
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeController.themeMode, 
            
            // Navigation.
            home: const AuthGate(),
            routes: {
              '/login': (_) => const LoginPage(),
              '/admin': (_) => const AdminShell(),
              '/admin/products': (_) => const AdminShell(child: ProductListPage()),
              '/admin/orders': (_) => const AdminShell(child: OrdersPage()),
              '/admin/categories': (_) => const AdminShell(child: CategoriesPage()),
              '/admin/inventory': (_) => const AdminShell(child: InventoryPage()),
              '/admin/audit': (_) => const AdminShell(child: AuditLogPage()),
              '/admin/settings': (_) => const AdminShell(child: SettingsPage()),
            },
          );
        },
      ),
    );
  }
}

