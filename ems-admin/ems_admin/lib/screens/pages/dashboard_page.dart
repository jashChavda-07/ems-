import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../../utils/mock_data.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/kpi_card.dart';
import 'widgets/analytics_chart.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dashboard',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Overview of your event management system',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  CustomButton(
                    text: 'Create Event',
                    onPressed: () {},
                    color: AppTheme.primaryColor,
                  ),
                  const SizedBox(width: 16),
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.file_download_outlined),
                    label: const Text('Export Report'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      side: const BorderSide(color: AppTheme.borderColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      foregroundColor: AppTheme.textPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 32),

          // KPI Section
          Row(
            children: [
              Expanded(
                child: KpiCard(
                  title: 'Total Events',
                  value: MockData.totalEvents.toString(),
                  icon: Icons.calendar_today,
                  iconColor: Colors.blue,
                  trend: '12%',
                  isPositive: true,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: KpiCard(
                  title: 'Total Speakers',
                  value: MockData.totalSpeakers.toString(),
                  icon: Icons.mic,
                  iconColor: Colors.purple,
                  trend: '5%',
                  isPositive: true,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: KpiCard(
                  title: 'Total Attendees',
                  value: MockData.totalAttendees.toString(),
                  icon: Icons.people,
                  iconColor: Colors.green,
                  trend: '18%',
                  isPositive: true,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: KpiCard(
                  title: 'Total Revenue',
                  value: MockData.totalRevenue,
                  icon: Icons.attach_money,
                  iconColor: Colors.orange,
                  trend: '8%',
                  isPositive: true,
                ),
              ),
            ],
          ),

          const SizedBox(height: 32),

          // Analytics Section
          Row(
            children: [
              Expanded(
                child: AnalyticsChart(
                  title: 'Event Growth',
                  spots: MockData.eventGrowthData,
                  lineColor: AppTheme.primaryColor,
                  maxY: 80,
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: AnalyticsChart(
                  title: 'Attendee Registration Trend',
                  spots: MockData.attendeeTrendData,
                  lineColor: AppTheme.secondaryColor,
                  maxY: 7000,
                ),
              ),
            ],
          ),

          const SizedBox(height: 32),

          // Bottom Section
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Upcoming Events
              Expanded(
                flex: 3,
                child: Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: AppTheme.borderColor),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Upcoming Events',
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            TextButton(
                              onPressed: () {},
                              child: const Text('View All'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: MockData.upcomingEvents.length,
                          separatorBuilder: (context, index) => const Divider(),
                          itemBuilder: (context, index) {
                            final event = MockData.upcomingEvents[index];
                            return ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: Container(
                                height: 48,
                                width: 48,
                                decoration: BoxDecoration(
                                  color: AppTheme.backgroundColor,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.event,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                              title: Text(
                                event['name']!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Text(
                                '${event['date']} • ${event['location']}',
                              ),
                              trailing: Chip(
                                label: Text(
                                  event['status']!,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.white,
                                  ),
                                ),
                                backgroundColor: _getStatusColor(
                                  event['status']!,
                                ),
                                padding: EdgeInsets.zero,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 24),
              // Recent Registrations
              Expanded(
                flex: 2,
                child: Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: AppTheme.borderColor),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Recent Registrations',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 16),
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: MockData.recentRegistrations.length,
                          separatorBuilder: (context, index) => const Divider(),
                          itemBuilder: (context, index) {
                            final reg = MockData.recentRegistrations[index];
                            return ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: CircleAvatar(
                                backgroundColor: Colors
                                    .primaries[index % Colors.primaries.length],
                                child: Text(reg['name']![0]),
                              ),
                              title: Text(
                                reg['name']!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Text(reg['email']!),
                              trailing: Text(
                                reg['time']!,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Upcoming':
        return Colors.blue;
      case 'Planning':
        return Colors.orange;
      case 'Pending':
        return Colors.grey;
      case 'Published':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}
