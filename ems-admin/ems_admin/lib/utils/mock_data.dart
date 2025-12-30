import 'package:fl_chart/fl_chart.dart';

class MockData {
  // KPI Data
  static const int totalEvents = 24;
  static const int totalSpeakers = 142;
  static const int totalAttendees = 12500;
  static const String totalRevenue = "\$1.2M";

  // Chart 1: Event Growth (Monthly)
  static final List<FlSpot> eventGrowthData = [
    const FlSpot(0, 12),
    const FlSpot(1, 15),
    const FlSpot(2, 18),
    const FlSpot(3, 22),
    const FlSpot(4, 30),
    const FlSpot(5, 35),
    const FlSpot(6, 42),
    const FlSpot(7, 45),
    const FlSpot(8, 50),
    const FlSpot(9, 55),
    const FlSpot(10, 62),
    const FlSpot(11, 70),
  ];

  // Chart 2: Attendee Registration Trend (Monthly)
  static final List<FlSpot> attendeeTrendData = [
    const FlSpot(0, 200),
    const FlSpot(1, 450),
    const FlSpot(2, 600),
    const FlSpot(3, 1200),
    const FlSpot(4, 1500),
    const FlSpot(5, 2200),
    const FlSpot(6, 2800),
    const FlSpot(7, 3200),
    const FlSpot(8, 4100),
    const FlSpot(9, 4500),
    const FlSpot(10, 5200),
    const FlSpot(11, 6000),
  ];

  // Upcoming Events
  static final List<Map<String, String>> upcomingEvents = [
    {
      "name": "Global Tech Summit 2025",
      "date": "Jan 15, 2025",
      "location": "San Francisco, CA",
      "status": "Upcoming",
    },
    {
      "name": "React Native Conf",
      "date": "Feb 20, 2025",
      "location": "London, UK",
      "status": "Planning",
    },
    {
      "name": "AI Future Symposium",
      "date": "Mar 10, 2025",
      "location": "New York, NY",
      "status": "Pending",
    },
  ];

  // Recent Registrations
  static final List<Map<String, String>> recentRegistrations = [
    {
      "name": "Alice Johnson",
      "email": "alice@example.com",
      "time": "2 mins ago",
    },
    {"name": "Bob Smith", "email": "bob.smith@tech.co", "time": "15 mins ago"},
    {
      "name": "Charlie Dave",
      "email": "charlie@startup.io",
      "time": "1 hour ago",
    },
    {"name": "Diana Ross", "email": "diana@design.net", "time": "3 hours ago"},
  ];

  // Events Table Data
  static final List<Map<String, dynamic>> allEvents = [
    {
      "id": "EVT-001",
      "name": "Global Tech Summit 2025",
      "date": "2025-01-15",
      "location": "San Francisco, CA",
      "status": "Published",
      "attendees": 1200,
    },
    {
      "id": "EVT-002",
      "name": "Design Leadeship Forum",
      "date": "2025-02-05",
      "location": "Online",
      "status": "Draft",
      "attendees": 0,
    },
    {
      "id": "EVT-003",
      "name": "SaaS Growth Matrix",
      "date": "2025-03-12",
      "location": "Austin, TX",
      "status": "Published",
      "attendees": 450,
    },
    {
      "id": "EVT-004",
      "name": "Flutter Forward 2.0",
      "date": "2025-04-20",
      "location": "Nairobi, Kenya",
      "status": "Upcoming",
      "attendees": 850,
    },
  ];

  // Speakers Data
  static final List<Map<String, String>> speakers = [
    {
      "name": "Dr. Emily Chen",
      "expertise": "Artificial Intelligence",
      "company": "DeepMind",
      "image": "assets/speaker1.png",
    },
    {
      "name": "Michael Ross",
      "expertise": "Product Management",
      "company": "Linear",
      "image": "assets/speaker2.png",
    },
    {
      "name": "Sarah Connor",
      "expertise": "Cyber Security",
      "company": "TechDef",
      "image": "assets/speaker3.png",
    },
    {
      "name": "James Bond",
      "expertise": "Espionage (Joking)",
      "company": "MI6",
      "image": "assets/speaker4.png",
    },
    {
      "name": "Lara Croft",
      "expertise": "Archeology",
      "company": "Tomb Raider Inc.",
      "image": "assets/speaker5.png",
    },
  ];

  // Attendees Data
  static final List<Map<String, String>> attendees = [
    {
      "name": "John Doe",
      "email": "john.doe@gmail.com",
      "ticket": "VIP",
      "event": "Global Tech Summit",
    },
    {
      "name": "Jane Smith",
      "email": "jane@outlook.com",
      "ticket": "General",
      "event": "React Native Conf",
    },
    {
      "name": "Robert Brown",
      "email": "rob.brown@yahoo.com",
      "ticket": "Early Bird",
      "event": "AI Future Symposium",
    },
    {
      "name": "Lisa Wang",
      "email": "lisa.wang@baidu.cn",
      "ticket": "Speaker",
      "event": "Global Tech Summit",
    },
  ];
}
