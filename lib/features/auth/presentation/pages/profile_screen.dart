import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/member_avatar.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../bloc/auth_bloc.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              // TODO: Navigate to edit profile
            },
          ),
        ],
      ),
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state is AuthAuthenticated) {
            final user = state.user;
            
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Profile header
                  Center(
                    child: Column(
                      children: [
                        MemberAvatar(
                          name: user.name,
                          imageUrl: user.avatar,
                          size: 100,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          user.name,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          user.email,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Profile info cards
                  _ProfileInfoCard(
                    icon: Icons.email,
                    title: 'Email',
                    value: user.email,
                  ),
                  const SizedBox(height: 16),
                  _ProfileInfoCard(
                    icon: Icons.phone,
                    title: 'Phone',
                    value: user.phone,
                  ),
                  const SizedBox(height: 16),
                  _ProfileInfoCard(
                    icon: Icons.calendar_today,
                    title: 'Member Since',
                    value: '${user.createdAt.day}/${user.createdAt.month}/${user.createdAt.year}',
                  ),
                  const SizedBox(height: 32),
                  // Action buttons
                  CustomButton(
                    label: 'Edit Profile',
                    onPressed: () {
                      // TODO: Navigate to edit profile
                    },
                    type: ButtonType.outline,
                    icon: Icons.edit,
                    isFullWidth: true,
                  ),
                  const SizedBox(height: 16),
                  CustomButton(
                    label: 'Change Password',
                    onPressed: () {
                      // TODO: Navigate to change password
                    },
                    type: ButtonType.outline,
                    icon: Icons.lock_outline,
                    isFullWidth: true,
                  ),
                  const SizedBox(height: 32),
                  // Logout button
                  BlocListener<AuthBloc, AuthState>(
                    listener: (context, state) {
                      if (state is AuthUnauthenticated) {
                        Navigator.of(context).pushNamedAndRemoveUntil(
                          '/login',
                          (route) => false,
                        );
                      }
                    },
                    child: BlocBuilder<AuthBloc, AuthState>(
                      builder: (context, state) {
                        return CustomButton(
                          label: 'Logout',
                          onPressed: () => _handleLogout(context),
                          type: ButtonType.primary,
                          icon: Icons.logout,
                          isFullWidth: true,
                          isLoading: state is AuthLoading,
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          }
          
          return const Center(
            child: Text('No user information available'),
          );
        },
      ),
    );
  }

  Future<void> _handleLogout(BuildContext context) async {
    final confirmed = await ConfirmDialog.show(
      context: context,
      title: 'Logout',
      message: 'Are you sure you want to logout?',
      confirmText: 'Logout',
      isDestructive: true,
    );
    
    if (confirmed == true && context.mounted) {
      context.read<AuthBloc>().add(LogoutRequested());
    }
  }
}

class _ProfileInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _ProfileInfoCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
