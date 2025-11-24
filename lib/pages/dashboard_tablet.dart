import 'package:flutter/material.dart';
import '../widgets/stat_card.dart';
import '../widgets/reminder_item.dart';
import '../widgets/ticket_card.dart';

class DashboardTablet extends StatelessWidget {
  const DashboardTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: LayoutBuilder(
        builder: (context, constraints) {
          double width = constraints.maxWidth;

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Dwaraka Pride Management",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),

             
                GridView.count(
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: width > 900 ? 3 : 2.1, 
                  physics: const NeverScrollableScrollPhysics(),
                  children: const [
                    StatCard(title: "Tickets Raised", value: "04", subtitle: "Active Tickets"),
                    StatCard(title: "Conference Bookings", value: "01", subtitle: "Total Bookings"),
                    StatCard(title: "Active Tenants", value: "12", subtitle: "Active Tenants"),
                    StatCard(title: "Pending Payments", value: "03", subtitle: "Overdue Payments"),
                  ],
                ),

                const SizedBox(height: 20),

               
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/images/Frame_250.png',
                      height: width > 900 ? 340 : 260, 
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

              
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: const [
                        Text(
                          "Reminders & Alerts",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 15),
                        ReminderItem(
                          title: "Payment Reminder!",
                          desc: "Pending rent from 2 tenants",
                        ),
                        ReminderItem(
                          title: "Maintenance Alert",
                          desc: "AC servicing scheduled tomorrow",
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Recent Tickets",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),

               
                GridView.count(
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  childAspectRatio: width > 900 ? 3.0 : 1.8,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  physics: const NeverScrollableScrollPhysics(),
                  children: const [
                    TicketCard(code: "S09", title: "AC Not Working", status: "Active Ticket"),
                    TicketCard(code: "S12", title: "Door Issue", status: "Pending Ticket"),
                    TicketCard(code: "S15", title: "Light Flickering", status: "Resolved Ticket"),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
