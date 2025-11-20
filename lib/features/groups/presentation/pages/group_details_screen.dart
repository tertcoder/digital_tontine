import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/currency_display.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/member_avatar.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../domain/entities/group.dart';
import 'edit_group_screen.dart';
import 'member_management_screen.dart';

class GroupDetailsScreen extends StatefulWidget {
  final Group group;

  const GroupDetailsScreen({
    super.key,
    required this.group,
  });

  @override
  State<GroupDetailsScreen> createState() => _GroupDetailsScreenState();
}

class _GroupDetailsScreenState extends State<GroupDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAdmin = widget.group.adminId == 'user_001'; // Mock current user check
    
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.group.name),
        actions: [
          if (isAdmin)
            PopupMenuButton<String>(
              onSelected: (value) {
                switch (value) {
                  case 'edit':
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => EditGroupScreen(group: widget.group),
                      ),
                    );
                    break;
                  case 'settings':
                    // Settings handled in the Settings tab
                    break;
                }
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'edit',
                  child: Row(
                    children: [
                      Icon(Icons.edit),
                      SizedBox(width: 8),
                      Text('Edit Group'),
                    ],
                  ),
                ),
                const PopupMenuItem(
                  value: 'settings',
                  child: Row(
                    children: [
                      Icon(Icons.settings),
                      SizedBox(width: 8),
                      Text('Settings'),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
      body: Column(
        children: [
          // Group header
          Container(
            padding: const EdgeInsets.all(24),
            color: AppColors.primary.withValues(alpha: 0.05),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.group,
                        color: AppColors.primary,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.group.name,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          StatusBadge(
                            text: widget.group.status.toString().split('.').last,
                            type: _getStatusBadgeType(widget.group.status),
                            isLarge: true,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _HeaderStat(
                        label: 'Total Savings',
                        child: CurrencyDisplay(
                          amount: widget.group.totalSavings,
                          style: theme.textTheme.headlineSmall,
                          compact: true,
                        ),
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 40,
                      color: AppColors.border,
                    ),
                    Expanded(
                      child: _HeaderStat(
                        label: 'Members',
                        child: Text(
                          '${widget.group.memberCount}',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Tabs
          TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'Overview'),
              Tab(text: 'Members'),
              Tab(text: 'Transactions'),
              Tab(text: 'Settings'),
            ],
          ),
          // Tab content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _OverviewTab(group: widget.group),
                _MembersTab(group: widget.group),
                _TransactionsTab(group: widget.group),
                _SettingsTab(group: widget.group, isAdmin: isAdmin),
              ],
            ),
          ),
        ],
      ),
    );
  }

  BadgeType _getStatusBadgeType(GroupStatus status) {
    switch (status) {
      case GroupStatus.active:
        return BadgeType.success;
      case GroupStatus.inactive:
        return BadgeType.warning;
      case GroupStatus.suspended:
        return BadgeType.error;
    }
  }
}

class _HeaderStat extends StatelessWidget {
  final String label;
  final Widget child;

  const _HeaderStat({
    required this.label,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Column(
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        child,
      ],
    );
  }
}

class _OverviewTab extends StatelessWidget {
  final Group group;

  const _OverviewTab({required this.group});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Group info card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Group Information',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                _InfoRow(
                  label: 'Description',
                  value: group.description,
                ),
                const SizedBox(height: 8),
                _InfoRow(
                  label: 'Contribution Amount',
                  value: '${CurrencyFormatter.format(group.contributionAmount)} BIF',
                ),
                const SizedBox(height: 8),
                _InfoRow(
                  label: 'Frequency',
                  value: group.contributionFrequency,
                ),
                const SizedBox(height: 8),
                _InfoRow(
                  label: 'Created',
                  value: DateFormatter.formatLong(group.createdAt),
                ),
                if (group.nextMeetingDate != null) ...[
                  const SizedBox(height: 8),
                  _InfoRow(
                    label: 'Next Meeting',
                    value: DateFormatter.formatLong(group.nextMeetingDate!),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Recent activity placeholder
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Recent Activity',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.timeline,
                        size: 48,
                        color: AppColors.textSecondary.withValues(alpha: 0.5),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'No recent activity',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _MembersTab extends StatelessWidget {
  final Group group;

  const _MembersTab({required this.group});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    // Mock members data
    final members = [
      {'name': 'Jean Mukasa', 'email': 'jean@example.com', 'status': 'Up to date', 'contributed': 400000.0},
      {'name': 'Marie Ndayishimiye', 'email': 'marie@example.com', 'status': 'Pending', 'contributed': 350000.0},
      {'name': 'Pierre Nzeyimana', 'email': 'pierre@example.com', 'status': 'Up to date', 'contributed': 300000.0},
      {'name': 'Grace Uwimana', 'email': 'grace@example.com', 'status': 'Up to date', 'contributed': 450000.0},
    ];
    
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: members.length,
      itemBuilder: (context, index) {
        final member = members[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: MemberAvatar(
              name: member['name'] as String,
            ),
            title: Text(
              member['name'] as String,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(member['email'] as String),
                const SizedBox(height: 4),
                Row(
                  children: [
                    StatusBadge(
                      text: member['status'] as String,
                      type: member['status'] == 'Up to date' 
                          ? BadgeType.success 
                          : BadgeType.pending,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Contributed: ${CurrencyFormatter.format(member['contributed'] as double)} BIF',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            trailing: const Icon(Icons.more_vert),
          ),
        );
      },
    );
  }
}

class _TransactionsTab extends StatelessWidget {
  final Group group;

  const _TransactionsTab({required this.group});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.receipt_long,
            size: 64,
            color: AppColors.textSecondary,
          ),
          SizedBox(height: 16),
          Text(
            'No transactions yet',
            style: TextStyle(
              fontSize: 18,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Group transactions will appear here',
            style: TextStyle(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsTab extends StatelessWidget {
  final Group group;
  final bool isAdmin;

  const _SettingsTab({
    required this.group,
    required this.isAdmin,
  });

  @override
  Widget build(BuildContext context) {
    if (!isAdmin) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.security,
              size: 64,
              color: AppColors.textSecondary,
            ),
            SizedBox(height: 16),
            Text(
              'Admin Only',
              style: TextStyle(
                fontSize: 18,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Only group administrators can access settings',
              style: TextStyle(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.edit),
                title: const Text('Edit Group'),
                subtitle: const Text('Update group information'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => EditGroupScreen(group: group),
                    ),
                  );
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.person_add),
                title: const Text('Manage Members'),
                subtitle: const Text('Add or remove members'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => MemberManagementScreen(group: group),
                    ),
                  );
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.notifications),
                title: const Text('Notifications'),
                subtitle: const Text('Configure group notifications'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // TODO: Navigate to notification settings
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: Icon(
              Icons.delete,
              color: AppColors.error,
            ),
            title: Text(
              'Delete Group',
              style: TextStyle(color: AppColors.error),
            ),
            subtitle: const Text('Permanently delete this group'),
            onTap: () {
              // TODO: Show delete confirmation dialog
            },
          ),
        ),
      ],
    );
  }
}
