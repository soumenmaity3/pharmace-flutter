import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../theme/app_colors.dart';

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  int _selectedTimeFilter = 1; // 0: Today, 1: This Week, 2: This Month, 3: Quarterly

  final List<String> _timeFilters = [
    'Today',
    'This Week',
    'This Month',
    'Quarterly',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Reports & Analytics',
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Comprehensive sales, revenue insights, and inventory analytics.',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton.filledTonal(
                    onPressed: _showExportOptionsBottomSheet,
                    icon: const Icon(Icons.file_download_outlined),
                    tooltip: 'Export Report',
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Time Range Selector
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _timeFilters.length,
                  separatorBuilder: (context, index) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final isSelected = _selectedTimeFilter == index;
                    return ChoiceChip(
                      label: Text(_timeFilters[index]),
                      selected: isSelected,
                      onSelected: (selected) {
                        if (selected) {
                          setState(() {
                            _selectedTimeFilter = index;
                          });
                        }
                      },
                      labelStyle: TextStyle(
                        color: isSelected
                            ? AppColors.white
                            : (isDark
                            ? AppColors.darkTextPrimary
                            : AppColors.lightTextPrimary),
                        fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.w500,
                      ),
                      selectedColor:
                      isDark ? AppColors.primaryDark : AppColors.primary,
                      backgroundColor: isDark
                          ? AppColors.darkSurface
                          : AppColors.lightSurfaceVariant,
                      side: BorderSide(
                        color: isSelected
                            ? Colors.transparent
                            : (isDark
                            ? AppColors.darkBorder
                            : AppColors.lightBorder),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 18),

              // Key Financial Metrics Grid
              _buildMetricsGrid(theme, isDark),

              const SizedBox(height: 20),

              // Sales Category Distribution
              _buildCategoryDistribution(theme, isDark),

              const SizedBox(height: 20),

              // Top Selling Medicines
              _buildTopSellingProducts(theme, isDark),

              const SizedBox(height: 20),

              // Staff Performance Summary
              _buildStaffPerformance(theme, isDark),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricsGrid(ThemeData theme, bool isDark) {
    // Dynamic values based on filter
    final sales = _selectedTimeFilter == 0
        ? '₹18,450'
        : (_selectedTimeFilter == 1
        ? '₹1,24,850'
        : (_selectedTimeFilter == 2 ? '₹4,86,200' : '₹14,50,000'));
    final orders = _selectedTimeFilter == 0
        ? '64'
        : (_selectedTimeFilter == 1
        ? '428'
        : (_selectedTimeFilter == 2 ? '1,680' : '5,120'));
    final profit = _selectedTimeFilter == 0
        ? '₹5,120'
        : (_selectedTimeFilter == 1
        ? '₹34,800'
        : (_selectedTimeFilter == 2 ? '₹1,35,000' : '₹4,05,000'));
    final refunds = _selectedTimeFilter == 0
        ? '₹450'
        : (_selectedTimeFilter == 1
        ? '₹2,150'
        : (_selectedTimeFilter == 2 ? '₹6,400' : '₹18,200'));

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.45,
      children: [
        _buildMetricCard(
          theme: theme,
          isDark: isDark,
          title: 'Total Revenue',
          value: sales,
          trend: '+14.2%',
          isPositiveTrend: true,
          icon: Icons.payments_outlined,
          color: isDark ? AppColors.primaryDark : AppColors.primary,
        ),
        _buildMetricCard(
          theme: theme,
          isDark: isDark,
          title: 'Total Bills',
          value: orders,
          trend: '+8.6%',
          isPositiveTrend: true,
          icon: Icons.receipt_long_outlined,
          color: isDark ? AppColors.cashierForeground : AppColors.cashierForeground,
        ),
        _buildMetricCard(
          theme: theme,
          isDark: isDark,
          title: 'Gross Margin',
          value: profit,
          trend: '~28.5%',
          isPositiveTrend: true,
          icon: Icons.trending_up_rounded,
          color: isDark ? AppColors.successDark : AppColors.success,
        ),
        _buildMetricCard(
          theme: theme,
          isDark: isDark,
          title: 'Refunds & Returns',
          value: refunds,
          trend: '-2.1%',
          isPositiveTrend: false,
          icon: Icons.published_with_changes_rounded,
          color: isDark ? AppColors.errorDark : AppColors.error,
        ),
      ],
    );
  }

  Widget _buildMetricCard({
    required ThemeData theme,
    required bool isDark,
    required String title,
    required String value,
    required String trend,
    required bool isPositiveTrend,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: isPositiveTrend
                      ? (isDark
                      ? AppColors.successDarkContainer
                      : AppColors.successLight)
                      : (isDark
                      ? AppColors.errorDarkContainer
                      : AppColors.errorLight),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  trend,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: isPositiveTrend
                        ? (isDark ? AppColors.successDark : AppColors.success)
                        : (isDark ? AppColors.errorDark : AppColors.error),
                  ),
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                title,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryDistribution(ThemeData theme, bool isDark) {
    final categories = [
      ('Prescription Medicines', 0.58, '₹72,400', AppColors.primary),
      ('OTC & Wellness', 0.24, '₹29,960', Colors.blueAccent),
      ('Personal Care', 0.12, '₹14,980', AppColors.gold),
      ('Surgical & Medical', 0.06, '₹7,510', Colors.purpleAccent),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sales by Category',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: SizedBox(
              height: 10,
              child: Row(
                children: categories.map((cat) {
                  return Expanded(
                    flex: (cat.$2 * 100).toInt(),
                    child: Container(color: cat.$4),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Column(
            children: categories.map((cat) {
              final percentage = (cat.$2 * 100).toStringAsFixed(0);
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: cat.$4,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        cat.$1,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Text(
                      cat.$3,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '($percentage%)',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTopSellingProducts(ThemeData theme, bool isDark) {
    final products = [
      ('Paracetamol 500mg', '1,420 Strips sold', '₹28,400', '1'),
      ('Amoxicillin 250mg', '890 Strips sold', '₹35,600', '2'),
      ('Vitamin C 500mg Chewable', '650 Packs sold', '₹13,000', '3'),
      ('Cetirizine 10mg Tablets', '520 Strips sold', '₹7,800', '4'),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Top Performing Items',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Units Sold',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < products.length; i++) ...[
            Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: i == 0
                        ? (isDark
                        ? AppColors.goldDarkContainer
                        : AppColors.goldLight)
                        : (isDark
                        ? AppColors.darkSurfaceVariant
                        : AppColors.lightSurfaceVariant),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      products[i].$4,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: i == 0
                            ? (isDark ? AppColors.goldDark : AppColors.gold)
                            : (isDark
                            ? AppColors.darkTextPrimary
                            : AppColors.lightTextPrimary),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        products[i].$1,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        products[i].$2,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  products[i].$3,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            if (i < products.length - 1) const Divider(height: 18),
          ],
        ],
      ),
    );
  }

  Widget _buildStaffPerformance(ThemeData theme, bool isDark) {
    final staff = [
      ('Alex Johnson', 'Pharmacist', '142 Bills Processed', '₹48,900'),
      ('Sarah Smith', 'Cashier', '118 Bills Processed', '₹36,250'),
      ('Rahul Kumar', 'Staff', '86 Bills Processed', '₹21,400'),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Shift & Duty Performance',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < staff.length; i++) ...[
            Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: isDark
                      ? AppColors.primaryDark.withValues(alpha: 0.3)
                      : AppColors.primaryContainer,
                  child: Text(
                    staff[i].$1[0],
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isDark ? AppColors.primaryLight : AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        staff[i].$1,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '${staff[i].$2} • ${staff[i].$3}',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  staff[i].$4,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            if (i < staff.length - 1) const Divider(height: 18),
          ],
        ],
      ),
    );
  }

  void _showExportOptionsBottomSheet() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final borderColor = isDark ? AppColors.darkBorder : AppColors.lightBorder;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border.all(color: borderColor),
          ),
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 38,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: borderColor,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Text(
                  'Export Report Summary',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Select format to generate and download analytics statement.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
                const SizedBox(height: 18),
                ListTile(
                  leading: const Icon(Icons.picture_as_pdf_outlined, color: Colors.redAccent),
                  title: const Text('Export as PDF Statement'),
                  subtitle: const Text('Formatted executive report for printing'),
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Generating PDF report...')),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.table_chart_outlined, color: Colors.green),
                  title: const Text('Export as Excel / CSV Sheet'),
                  subtitle: const Text('Raw transactions and itemized sales data'),
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Exporting CSV spreadsheet...')),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
