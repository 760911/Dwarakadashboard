import 'package:flutter/material.dart';
import '../widgets/stat_card.dart';
import '../widgets/reminder_item.dart';
import '../widgets/ticket_card.dart';

class DashboardMobile extends StatelessWidget {
  const DashboardMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Dwaraka Pride Management",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

           
            Column(
              children: const [
                StatCard(title: "Tickets Raised", value: "04", subtitle: "Active Tickets"),
                SizedBox(height: 10),
                StatCard(title: "Conference Bookings", value: "01", subtitle: "Total Bookings"),
                SizedBox(height: 10),
                StatCard(title: "Active Tenants", value: "12", subtitle: "Active Tenants"),
                SizedBox(height: 10),
                StatCard(title: "Pending Payments", value: "03", subtitle: "Overdue Payments"),
              ],
            ),

            const SizedBox(height: 20),

         
            Card(
              elevation: 4,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/images/Frame_250.png',
                  height: 250,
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
                    Text("Reminders & Alerts",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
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
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Column(
              children: const [
                TicketCard(code: "S09", title: "AC Not Working", status: "Active Ticket"),
                SizedBox(height: 10),
                TicketCard(code: "S12", title: "Door Issue", status: "Pending Ticket"),
                SizedBox(height: 10),
                TicketCard(code: "S15", title: "Light Flickering", status: "Resolved Ticket"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
