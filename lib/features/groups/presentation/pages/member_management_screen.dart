import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/member_avatar.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/currency_display.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../domain/entities/group.dart';

class MemberManagementScreen extends StatefulWidget {
  final Group group;

  const MemberManagementScreen({
    super.key,
    required this.group,
  });

  @override
  State<MemberManagementScreen> createState() => _MemberManagementScreenState();
}

class _MemberManagementScreenState extends State<MemberManagementScreen> {
  final TextEditingController _searchController = TextEditingController();
  
  // Mock members data
  final List<Map<String, dynamic>> _members = [
    {
      'id': 'mem_001',
      'name': 'Jean Mukasa',
      'email': 'jean@example.com',
      'phone': '+257 79 123 456',
      'status': 'Up to date',
      'contributed': 400000.0,
      'joinedDate': DateTime(2024, 1, 15),
      'isAdmin': true,
    },
    {
      'id': 'mem_002',
      'name': 'Marie Ndayishimiye',
      'email': 'marie@example.com',
      'phone': '+257 79 234 567',
      'status': 'Pending',
      'contributed': 350000.0,
      'joinedDate': DateTime(2024, 1, 20),
      'isAdmin': false,
    },
    {
      'id': 'mem_003',
      'name': 'Pierre Nzeyimana',
      'email': 'pierre@example.com',
      'phone': '+257 79 345 678',
      'status': 'Up to date',
      'contributed': 300000.0,
      'joinedDate': DateTime(2024, 2, 1),
      'isAdmin': false,
    },
    {
      'id': 'mem_004',
      'name': 'Grace Uwimana',
      'email': 'grace@example.com',
      'phone': '+257 79 456 789',
      'status': 'Up to date',
      'contributed': 450000.0,
      'joinedDate': DateTime(2024, 2, 10),
      'isAdmin': false,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showAddMemberDialog() {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final phoneController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Member'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: phoneController,
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Implement add member logic
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Member added successfully!'),
                  backgroundColor: AppColors.success,
                ),
              );
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showMemberOptions(Map<String, dynamic> member) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('View Details'),
              onTap: () {
                Navigator.pop(context);
                _showMemberDetails(member);
              },
            ),
            if (!member['isAdmin'])
              ListTile(
                leading: const Icon(Icons.admin_panel_settings),
                title: const Text('Make Admin'),
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Implement make admin logic
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${member['name']} is now an admin'),
                      backgroundColor: AppColors.success,
                    ),
                  );
                },
              ),
            if (!member['isAdmin'])
              ListTile(
                leading: const Icon(Icons.remove_circle_outline, color: AppColors.error),
                title: const Text('Remove Member', style: TextStyle(color: AppColors.error)),
                onTap: () {
                  Navigator.pop(context);
                  _confirmRemoveMember(member);
                },
              ),
          ],
        ),
      ),
    );
  }

  void _showMemberDetails(Map<String, dynamic> member) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(member['name']),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DetailRow(label: 'Email', value: member['email']),
            const SizedBox(height: 8),
            _DetailRow(label: 'Phone', value: member['phone']),
            const SizedBox(height: 8),
            _DetailRow(
              label: 'Total Contributed',
              value: '${CurrencyFormatter.format(member['contributed'])} BIF',
            ),
            const SizedBox(height: 8),
            _DetailRow(label: 'Status', value: member['status']),
            const SizedBox(height: 8),
            _DetailRow(
              label: 'Joined',
              value: '${member['joinedDate'].day}/${member['joinedDate'].month}/${member['joinedDate'].year}',
            ),
            if (member['isAdmin']) ...[
              const SizedBox(height: 8),
              const Chip(
                label: Text('Admin'),
                backgroundColor: AppColors.primary,
                labelStyle: TextStyle(color: Colors.white),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _confirmRemoveMember(Map<String, dynamic> member) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove Member'),
        content: Text('Are you sure you want to remove ${member['name']} from this group?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // TODO: Implement remove member logic
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${member['name']} has been removed'),
                  backgroundColor: AppColors.success,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Members'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add),
            onPressed: _showAddMemberDialog,
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search members...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),

          // Members Count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  '${_members.length} Members',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: _showAddMemberDialog,
                  icon: const Icon(Icons.add),
                  label: const Text('Add Member'),
                ),
              ],
            ),
          ),

          // Members List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _members.length,
              itemBuilder: (context, index) {
                final member = _members[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: MemberAvatar(
                      name: member['name'],
                    ),
                    title: Row(
                      children: [
                        Text(
                          member['name'],
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (member['isAdmin']) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'Admin',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(member['email']),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            StatusBadge(
                              text: member['status'],
                              type: member['status'] == 'Up to date'
                                  ? BadgeType.success
                                  : BadgeType.pending,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${CurrencyFormatter.format(member['contributed'])} BIF',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.more_vert),
                      onPressed: () => _showMemberOptions(member),
                    ),
                    contentPadding: const EdgeInsets.all(12),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddMemberDialog,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.person_add),
        label: const Text('Add Member'),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
