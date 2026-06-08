import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/nested_appbar.dart';
import '../../../../core/widgets/primary_scaffold.dart';
import '../../../auth/presentation/providers/auth_notifier.dart';
import '../widgets/menu_item.dart';

@RoutePage()
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider.select((value) => value.user));
    final isDark = context.isDarkMode;

    return PrimaryScaffold(
      appBar: const NestedAppbar(title: 'Profile'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Image
            Center(
              child: Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.black12, width: 1),
                    ),
                    child: const CircleAvatar(
                      radius: 50,
                      backgroundImage: NetworkImage(
                        'https://i.pravatar.cc/300',
                      ), // Placeholder image
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Name and Username
            Text(
              user.value?.name ?? 'Parves Ahamad',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              '@${user.value?.name.toLowerCase().replaceAll(' ', '') ?? 'parvesahamad'}',
              style: const TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 20),
            // Edit Profile Button
            SizedBox(
              width: 150,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text('Edit Profile'),
              ),
            ),
            const SizedBox(height: 30),
            const Divider(),
            // Menu Items
            MenuItem(
              icon: Icons.settings_outlined,
              title: 'Settings',
              onTap: () {},
            ),
            MenuItem(
              icon: Icons.assignment_outlined,
              title: 'My Orders',
              onTap: () {},
            ),
            MenuItem(
              icon: Icons.location_on_outlined,
              title: 'Address',
              onTap: () {},
            ),
            MenuItem(
              icon: Icons.lock_outline,
              title: 'Change Password',
              onTap: () {},
            ),
            const Divider(),
            MenuItem(
              icon: Icons.help_outline,
              title: 'Help & Support',
              onTap: () {},
            ),
            MenuItem(
              icon: Icons.logout,
              title: 'Log out',
              onTap: () {
                ref.read(authProvider.notifier).logout();
              },
              showTrailing: false,
            ),
          ],
        ),
      ),
    );
  }
}
